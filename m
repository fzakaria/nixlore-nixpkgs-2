From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LXDE small modifications
Date: Mon, 08 Feb 2021 12:29:12 +0000
Message-ID: <112366.rc572008416@nixpkgs.nixlore.dev>
In-Reply-To: <112366.patch.4ba25bcd028c@nixpkgs.nixlore.dev>
References: <112366@nixpkgs.nixlore.dev> <112366.patch.4ba25bcd028c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112366#discussion_r572008416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxrandr/default.nix b/pkgs/desktops/lxde/core/lxrandr/default.nix
> @@ -1,23 +1,37 @@
> [...]
> +    (if withGtk3 then gtk3 else gtk2)
> +  ];
>  
>    meta = with lib; {
>      description = "Standard screen manager of LXDE";
>      homepage = "https://lxde.org/";
> -    license = lib.licenses.gpl2;
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
