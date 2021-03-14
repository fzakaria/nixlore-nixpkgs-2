From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 14 Mar 2021 02:46:16 +0000
Message-ID: <114879.rc593831498@nixpkgs.nixlore.dev>
In-Reply-To: <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r593831498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -13,38 +12,45 @@
> [...]
>      vala
> -    cmake
> +    glib
>      wrapGAppsHook
>    ];
>  
>    buildInputs = [
> +    gsettings-desktop-schemas

Are g-d-s actually needed? Do not see them mentioned in the source code.
