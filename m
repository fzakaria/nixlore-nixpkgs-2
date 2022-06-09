From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 09 Jun 2022 23:30:37 +0000
Message-ID: <172660.rc894036934@nixpkgs.nixlore.dev>
In-Reply-To: <172660.patch.94f5bd2051f5@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.patch.94f5bd2051f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r894036934
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -27,13 +28,14 @@
> [...]
> +, firmware ? openSha256 != null
>  }:
>  
>  with lib;
>  
>  assert !libsOnly -> kernel != null;
>  assert versionOlder version "391" -> sha256_32bit != null;
> -assert versionAtLeast version "391" -> stdenv.hostPlatform.system == "x86_64-linux";

Same as above.
