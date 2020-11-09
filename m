From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 02:02:09 +0000
Message-ID: <102537.rc519516282@nixpkgs.nixlore.dev>
In-Reply-To: <102537.patch.060d20de2415@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.patch.060d20de2415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519516282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/make-dbus-conf.nix b/pkgs/development/libraries/dbus/make-dbus-conf.nix
> @@ -1,6 +1,7 @@
>  { runCommand, writeText, libxslt, dbus
>  , serviceDirectories ? []
>  , suidHelper ? "/var/setuid-wrappers/dbus-daemon-launch-helper"
> +, apparmor ? "enabled" # one of enabled, disabled, required

if this is changed https://github.com/NixOS/nixpkgs/pull/102537/files#r519515886 it should be here as well
