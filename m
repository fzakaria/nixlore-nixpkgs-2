From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Thu, 01 Sep 2022 20:08:10 +0000
Message-ID: <189331.rc961058387@nixpkgs.nixlore.dev>
In-Reply-To: <189331.patch.8b49f44a775a@nixpkgs.nixlore.dev>
References: <189331@nixpkgs.nixlore.dev> <189331.patch.8b49f44a775a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189331#discussion_r961058387
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -47,6 +47,22 @@ let
> [...]
>        };
>  
> +      _2gua.rainbow-brackets = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          publisher = "2gua"
> +          name = "Rainbow Brackets";
> +          version = "0.0.6";
> +          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI="

```suggestion
          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI=";
```
