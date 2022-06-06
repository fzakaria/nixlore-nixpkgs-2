From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.broadcom_sta: fix build for Linux 5.18
Date: Mon, 06 Jun 2022 18:02:03 +0000
Message-ID: <176519.rc890401138@nixpkgs.nixlore.dev>
In-Reply-To: <176519.rc890123144@nixpkgs.nixlore.dev>
References: <176519@nixpkgs.nixlore.dev> <176519.rc890123144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176519#discussion_r890401138
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation {
>      ./linux-5.9.patch
>      # source: https://github.com/archlinux/svntogit-community/blob/5ec5b248976f84fcd7e3d7fae49ee91289912d12/trunk/012-linux517.patch
>      ./linux-5.17.patch
> +    # source: https://github.com/archlinux/svntogit-community/blob/packages/broadcom-wl-dkms/trunk/013-linux518.patch
> +    ./linux-5.18.patch

Well, yes. I just followed suit to what our predecessors did.
