From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] android-tools: Fix build with protobuf-3.23
Date: Fri, 18 Aug 2023 06:49:12 +0000
Message-ID: <249692.rc1298071490@nixpkgs.nixlore.dev>
In-Reply-To: <249692.rc1297997167@nixpkgs.nixlore.dev>
References: <249692@nixpkgs.nixlore.dev> <249692.rc1297997167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249692#discussion_r1298071490
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -16,6 +16,19 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix building with newer protobuf versions.
> +    (fetchpatch {
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/android-tools/-/raw/main/protobuf-23.patch";
> +      hash = "sha256-KznGgZdYT6e5wG3gtfJ6i93bYfp/JFygLW/ZzvXUA0Y=";
> +    })

Both done.
