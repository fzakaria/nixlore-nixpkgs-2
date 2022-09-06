From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Tue, 06 Sep 2022 15:19:58 +0000
Message-ID: <189331.rc963842428@nixpkgs.nixlore.dev>
In-Reply-To: <189331.patch.8b49f44a775a@nixpkgs.nixlore.dev>
References: <189331@nixpkgs.nixlore.dev> <189331.patch.8b49f44a775a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189331#discussion_r963842428
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -47,6 +47,22 @@ let
> [...]
> +      _2gua.rainbow-brackets = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          publisher = "2gua";
> +          name = "Rainbow Brackets";
> +          version = "0.0.6";
> +          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI=";
> +        };
> +        meta = {

```suggestion
        meta = with lib; {
```
