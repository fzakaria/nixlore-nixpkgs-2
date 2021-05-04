From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {dockbarx,xfce.xfce4-dockbarx-plugin}: update and fixes
Date: Tue, 04 May 2021 12:14:02 +0000
Message-ID: <121433.rc625729186@nixpkgs.nixlore.dev>
In-Reply-To: <121433.rc625167561@nixpkgs.nixlore.dev>
References: <121433@nixpkgs.nixlore.dev> <121433.rc625167561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121433#discussion_r625729186
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dockbarx/default.nix b/pkgs/applications/misc/dockbarx/default.nix
> @@ -1,40 +1,77 @@
> [...]
> -    homepage = "https://launchpad.net/dockbar/";
> -    description = "Lightweight taskbar / panel replacement for Linux which works as a stand-alone dock";
> -    license = licenses.gpl3;
> +    homepage = "https://github.com/xuzhen/xfce4-dockbarx-plugin";
> +    description = "Lightweight taskbar/panel replacement which works as a stand-alone dock";
> +    license = licenses.gpl3Only;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.volth ];

Done.
