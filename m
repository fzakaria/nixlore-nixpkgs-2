From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numactl: enable on all linux platforms
Date: Sat, 20 Feb 2021 05:02:20 +0000
Message-ID: <113746.rc579596696@nixpkgs.nixlore.dev>
In-Reply-To: <113746.patch.d84c45d40763@nixpkgs.nixlore.dev>
References: <113746@nixpkgs.nixlore.dev> <113746.patch.d84c45d40763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113746#discussion_r579596696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numactl/default.nix b/pkgs/os-specific/linux/numactl/default.nix
> @@ -26,6 +28,13 @@ stdenv.mkDerivation rec {
>      description = "Library and tools for non-uniform memory access (NUMA) machines";
>      homepage = "https://github.com/numactl/numactl";
>      license = with licenses; [ gpl2 lgpl21 ]; # libnuma is lgpl21
> -    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
> +    platforms = [
> +      "i686-linux"

Maybe we can set this to just linux?
