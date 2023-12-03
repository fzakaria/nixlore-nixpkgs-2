From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-app-launch: init at 0.1.8
Date: Sun, 03 Dec 2023 20:17:03 +0000
Message-ID: <245803.rc1413199322@nixpkgs.nixlore.dev>
In-Reply-To: <245803.rc1413182531@nixpkgs.nixlore.dev>
References: <245803@nixpkgs.nixlore.dev> <245803.rc1413182531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245803#discussion_r1413199322
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    sphinx
> +  ];
> +
> +  buildInputs = [
> +    cmake-extras
> +    curl
> +    dbus
> +    gobject-introspection

Moved it.
