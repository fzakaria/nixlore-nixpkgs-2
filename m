From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.applet-window-appmenu: init at unstable-2022-06-27
Date: Sat, 14 Oct 2023 23:12:28 +0000
Message-ID: <259478.rc1359669841@nixpkgs.nixlore.dev>
In-Reply-To: <259478.patch.0cd23f39223a@nixpkgs.nixlore.dev>
References: <259478@nixpkgs.nixlore.dev> <259478.patch.0cd23f39223a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259478#discussion_r1359669841
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/applet-window-appmenu/default.nix b/pkgs/development/libraries/applet-window-appmenu/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, plasma-workspace
> +, libSM
> +, qtx11extras
> +, kwindowsystem
> +, libdbusmenu
> +}:
> +
> +mkDerivation rec {

Could you try using `stdenv.mkDerivation` here? #180841
