From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Pantheon updates 2021-09-22
Date: Thu, 23 Sep 2021 13:29:34 +0000
Message-ID: <139057.rc714798542@nixpkgs.nixlore.dev>
In-Reply-To: <139057.patch.6632becbe02c@nixpkgs.nixlore.dev>
References: <139057@nixpkgs.nixlore.dev> <139057.patch.6632becbe02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139057#discussion_r714798542
X-GitHub-Login: SuperSandro2000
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

Please remove the unused fetchpatch from inputs.
