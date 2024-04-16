From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Apr 2024 18:12:45 +0000
Message-ID: <244908.rc1567769933@nixpkgs.nixlore.dev>
In-Reply-To: <244908.patch.772fc787d154@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev> <244908.patch.772fc787d154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#discussion_r1567769933
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3217,6 +3218,32 @@ let
> [...]
>        };
>  
> +      sourcery.sourcery = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "sourcery";
> +          publisher = "sourcery";
> +          version = "1.15.0";
> +          sha256 = "sha256-aRUg/MZfMj9ZbuGy5CZGZ1LGHC5KMAVYWQAbe0scHYQ=";

```suggestion
          hash = "sha256-aRUg/MZfMj9ZbuGy5CZGZ1LGHC5KMAVYWQAbe0scHYQ=";
```
