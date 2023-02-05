From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: 0.5.1 -> 1.0.0
Date: Sun, 05 Feb 2023 12:17:59 +0000
Message-ID: <214084.rc1096675304@nixpkgs.nixlore.dev>
In-Reply-To: <214084.patch.32d143a6f87d@nixpkgs.nixlore.dev>
References: <214084@nixpkgs.nixlore.dev> <214084.patch.32d143a6f87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214084#discussion_r1096675304
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/iptsd/default.nix b/pkgs/applications/misc/iptsd/default.nix
> @@ -1,37 +1,67 @@
> [...]
>  
>    # Original installs udev rules and service config into global paths
>    postPatch = ''
> -    substituteInPlace meson.build \
> +    substituteInPlace etc/meson.build \
>        --replace "install_dir: unitdir" "install_dir: datadir" \
> -      --replace "install_dir: rulesdir" "install_dir: datadir" \
> +      #--replace "install_dir: rulesdir" "install_dir: datadir" \

Why is this commented out instead of deleted.
