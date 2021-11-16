From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 16 Nov 2021 14:44:53 +0000
Message-ID: <108063.rc750344933@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r750344933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixdoc/nixdoc-commonmark.nix b/pkgs/tools/nix/nixdoc/nixdoc-commonmark.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoSha256 = "sha256-ZQPtKQ8tScGzgaXTL24/rPSNr2cW3zxlxXxJWTN6Zts=";
> +
> +  meta = with lib; {
> +    description = "Generate documentation for Nix functions";
> +    homepage = "https://github.com/nix-community/nixdoc";
> +    license = [ licenses.gpl3 ];
> +    maintainers = [ maintainers.tazjin ];
> +    platforms = platforms.unix;

```suggestion
```
default of buildRustPackage
