From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:56:36 +0000
Message-ID: <108366.rc607380612@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.37a18cd55baf@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.37a18cd55baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/dbus-test-runner/default.nix b/pkgs/desktops/lomiri/dbus-test-runner/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildFlags = [ "CFLAGS=-Wno-error" ];
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ autoreconfHook gnome3.gnome-common intltool pkg-config bustle ];
> +
> +  buildInputs = [ glib dbus-glib ];
> +}

Missing meta.
