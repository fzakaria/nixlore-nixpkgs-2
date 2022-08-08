From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Mon, 08 Aug 2022 17:04:52 +0000
Message-ID: <185684.rc940468986@nixpkgs.nixlore.dev>
In-Reply-To: <185684.patch.06009040d319@nixpkgs.nixlore.dev>
References: <185684@nixpkgs.nixlore.dev> <185684.patch.06009040d319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185684#discussion_r940468986
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -47,6 +47,21 @@ let
> [...]
> +        mktplcRef = {
> +          publisher = "2gua";
> +          name = "Rainbow Brackets";
> +          version = "0.0.6";
> +          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI=";
> +        };
> +        meta = with lib; {
> +          description = "Provides rainbow coloured brackets";

```suggestion
          description = "A rainbow brackets extension for VS Code";
```
