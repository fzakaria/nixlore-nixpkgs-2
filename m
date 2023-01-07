From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_vulkan_beta: 515.49.25 -> 525.47.04
Date: Sat, 07 Jan 2023 18:01:49 +0000
Message-ID: <206857.rc1064030768@nixpkgs.nixlore.dev>
In-Reply-To: <206857.rc1063444464@nixpkgs.nixlore.dev>
References: <206857@nixpkgs.nixlore.dev> <206857.rc1063444464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206857#discussion_r1064030768
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -53,13 +53,13 @@ rec {
> [...]
> -    settingsVersion = "515.48.07";
> -    sha256_64bit = "sha256-5j+YtKaPhDxd9bcPX10ViugLMCTXEYJfod+ecn3SHWc=";
> -    openSha256 = "sha256-EnZXEvic9GdcNbcvpmbDkq6YPYqypBKyEXxFJJJJpKk=";
> -    settingsSha256 = "sha256-XwdMsAAu5132x2ZHqjtFvcBJk6Dao7I86UksxrOkknU=";
> -    persistencedSha256 = "sha256-BTfYNDJKe4tOvV71/1JJSPltJua0Mx/RvDcWT5ccRRY=";
> +    version = "525.47.04";
> +    persistencedVersion = "525.60.11";
> +    settingsVersion = "525.60.11";

https://github.com/NVIDIA/nvidia-settings/compare/525.60.11...525.78.01

Seems like they haven't added required nvml features, so that should be fine.
