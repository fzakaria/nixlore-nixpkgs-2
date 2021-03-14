From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 14 Mar 2021 02:48:10 +0000
Message-ID: <114879.rc593831691@nixpkgs.nixlore.dev>
In-Reply-To: <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r593831691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -13,38 +12,45 @@
> [...]
>      meson
>      ninja
>      pkg-config
>      desktop-file-utils
> +    appstream-glib
>      vala
> -    cmake
> +    glib

Which tool do we need this here for? Could you add a comment?
