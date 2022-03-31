From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 31 Mar 2022 07:31:01 +0000
Message-ID: <148550.rc839270626@nixpkgs.nixlore.dev>
In-Reply-To: <148550.rc823560069@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.rc823560069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r839270626
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,170 +1,159 @@
> [...]
> +
> +, colladaSupport ? true
> +, opencollada
> +
> +, spaceNavSupport ? stdenv.isLinux
> +, libspnav
> +
> +, waylandSupport ? false

From @kanashimia's comment (https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-986272008), wayland support is quite experimental and disabled by default upstream.
