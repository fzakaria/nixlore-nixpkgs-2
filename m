From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.2.1 -> 0.3.0
Date: Thu, 05 Aug 2021 10:20:15 +0000
Message-ID: <132764.rc683325220@nixpkgs.nixlore.dev>
In-Reply-To: <132764.patch.4d167d07db31@nixpkgs.nixlore.dev>
References: <132764@nixpkgs.nixlore.dev> <132764.patch.4d167d07db31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132764#discussion_r683325220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
> @@ -22,43 +22,34 @@
> [...]
> -    sha256 = "0sdr4zkix8x3vmna4i946y3whpj7fqizpaac6yj7w0as9d6hj0iq";
> +    rev = version;
> +    sha256 = "sha256-v8LGiQG/n1IXeVMPWyiP9MgZzZLW78JftvxnRVTswaM=";
>    };
>  
> -  patches = [
> -    # To fix the build with wlroots 0.14:
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
