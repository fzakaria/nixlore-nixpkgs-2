From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnix-lsp: 0.1.0 -> unstable-2021-07-18
Date: Tue, 20 Jul 2021 21:46:21 +0000
Message-ID: <130836.rc673515369@nixpkgs.nixlore.dev>
In-Reply-To: <130836.patch.4cf708d105a6@nixpkgs.nixlore.dev>
References: <130836@nixpkgs.nixlore.dev> <130836.patch.4cf708d105a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130836#discussion_r673515369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rnix-lsp/default.nix b/pkgs/development/tools/rnix-lsp/default.nix
> @@ -2,21 +2,21 @@
> [...]
> +    sha256 = "sha256-w0hpyFXxltmOpbBKNQ2tfKRWELQzStc/ho1EcNyYaWc=";
>    };
>  
> -  cargoSha256 = "1akapxrh38g44531r25dgik8y5qyy9y6zb031hg8v61px2ajs39s";
> +  cargoSha256 = "sha256-X6eCwi2zxEUZA54SIHiqjLOXGIfxwoAVe7VdCnBe7TE=";
>  
>    meta = with lib; {
>      description = "A work-in-progress language server for Nix, with syntax checking and basic completion";

```suggestion
    description = "A work-in-progress language server for Nix, with syntax checking and basic completion";
    homepage = "https://github.com/nix-community/rnix-lsp";
```
