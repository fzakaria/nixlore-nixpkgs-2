From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Wed, 22 Sep 2021 17:01:55 +0000
Message-ID: <138956.c925113722@nixpkgs.nixlore.dev>
In-Reply-To: <138956@nixpkgs.nixlore.dev>
References: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-925113722
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need to add `/var/lib/flatpak/exports` to `services.dbus.packages`:

https://github.com/NixOS/nixpkgs/blob/63ec2613bd109c36d29aaf015152da92a7984f7f/nixos/modules/services/system/dbus.nix#L16
https://github.com/NixOS/nixpkgs/blob/63ec2613bd109c36d29aaf015152da92a7984f7f/pkgs/development/libraries/dbus/make-dbus-conf.nix
