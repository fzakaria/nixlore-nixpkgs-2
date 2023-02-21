From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin Iosevka when building iosevka-comfy
Date: Tue, 21 Feb 2023 08:33:16 +0000
Message-ID: <217383.rc1112721683@nixpkgs.nixlore.dev>
In-Reply-To: <217383.patch.b68a2fc6d4b2@nixpkgs.nixlore.dev>
References: <217383@nixpkgs.nixlore.dev> <217383.patch.b68a2fc6d4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217383#discussion_r1112721683
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -23,25 +23,40 @@ let
> [...]
> +            hash = "sha256-sfItIMl9HOUykoZPsNKRGKwgkSWvNGUe3czHE8qFG5w=";
> +          };
> +
> +          npmDepsHash = "sha256-HaO2q1f+hX3LjccuVCQaqQZCdUH9r7+jiFOR+3m8Suw=";
> +
> +          meta = with lib; {
> +            inherit (src.meta) homepage;
> +            description = ''

is it possible to reuse the `meta` field of the base `iosevka` package?
