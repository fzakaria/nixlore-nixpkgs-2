From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin Iosevka when building iosevka-comfy
Date: Tue, 21 Feb 2023 14:21:14 +0000
Message-ID: <217383.rc1113132194@nixpkgs.nixlore.dev>
In-Reply-To: <217383.rc1112721683@nixpkgs.nixlore.dev>
References: <217383@nixpkgs.nixlore.dev> <217383.rc1112721683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217383#discussion_r1113132194
X-GitHub-Login: lunik1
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

I am not convinced there is much advantage to doing so, most of the meta information is different to `iosevka`.
