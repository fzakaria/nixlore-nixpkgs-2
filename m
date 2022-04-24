From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Misc static fixes
Date: Sun, 24 Apr 2022 21:22:14 +0000
Message-ID: <170115.rc857180700@nixpkgs.nixlore.dev>
In-Reply-To: <170115.rc857177243@nixpkgs.nixlore.dev>
References: <170115@nixpkgs.nixlore.dev> <170115.rc857177243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170115#discussion_r857180700
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -687,6 +687,7 @@ stdenv.mkDerivation {
>      description = "A system and service manager for Linux";
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
> +    broken = stdenv.hostPlatform.isStatic;

done
