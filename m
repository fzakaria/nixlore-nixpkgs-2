From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add CompEng0001
Date: Tue, 06 Sep 2022 11:17:56 +0000
Message-ID: <189992.rc963584346@nixpkgs.nixlore.dev>
In-Reply-To: <189992.r1097404727@nixpkgs.nixlore.dev>
References: <189992@nixpkgs.nixlore.dev> <189992.r1097404727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189992#discussion_r963584346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -48,6 +48,22 @@ let
>          };
>        };
>  
> +      _2gua.rainbow-brackets = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          publisher = "2gua"

```suggestion
          publisher = "2gua";
```
