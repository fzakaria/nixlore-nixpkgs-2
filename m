From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Wed, 21 Apr 2021 04:33:07 +0000
Message-ID: <119986.rc617192622@nixpkgs.nixlore.dev>
In-Reply-To: <119986.rc617184039@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.rc617184039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r617192622
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -90,16 +109,43 @@ stdenv.mkDerivation rec {
> [...]
> +    util-linux
> +    libselinux
> +    libsepol
> +    libthai
> +    libdatrie
> +    libxkbcommon
> +    epoxy
> +    dbus_daemon

thanks
