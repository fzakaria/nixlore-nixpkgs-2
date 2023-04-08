From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Sat, 08 Apr 2023 23:18:09 +0000
Message-ID: <219815.rc1161168783@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1159882485@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1159882485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1161168783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, symlinkJoin
> +}:
> +
> +let
> +  inherit (torch) cudaCapabilities cudaPackages cudaSupport;
> +  inherit (cudaPackages) backendStdenv cudaVersion;
> +
> +  # for cuda support, we are waiting on opencv: misc CUDA-related updates and fixes; add enableLto #221370

It's currently in staging-next https://nixpk.gs/pr-tracker.html?pr=221370

I would suggest to just leave this open until that is merged which will be very soon.
