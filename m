From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Pantheon updates 2021-09-22
Date: Thu, 23 Sep 2021 13:38:35 +0000
Message-ID: <139057.rc714806893@nixpkgs.nixlore.dev>
In-Reply-To: <139057.rc714798542@nixpkgs.nixlore.dev>
References: <139057@nixpkgs.nixlore.dev> <139057.rc714798542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139057#discussion_r714806893
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
> @@ -60,12 +60,6 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        touchegg = touchegg;
>      })
> -    # Upstream code not respecting our localedir
> -    # https://github.com/elementary/switchboard-plug-mouse-touchpad/pull/185
> -    (fetchpatch {

https://github.com/NixOS/nixpkgs/pull/139163
