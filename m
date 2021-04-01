From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:58:58 +0000
Message-ID: <118269.rc605879959@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.31a3099d4b4b@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.31a3099d4b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605879959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dislocker/default.nix b/pkgs/tools/filesystems/dislocker/default.nix
> @@ -17,14 +18,24 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    # This patch
> +    #   1. adds support for the latest FUSE on macOS
> +    #   2. uses pkg-config to find libfuse instead of searching in predetermined
> +    #      paths
> +    #
> +    # https://github.com/Aorimn/dislocker/pull/246
> +    ./use-pkgconfig.patch

Can we fetch the patch instead?
