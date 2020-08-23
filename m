From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 display abnormal
Date: Sun, 23 Aug 2020 00:51:17 +0000
Message-ID: <95967.c678714785@nixpkgs.nixlore.dev>
In-Reply-To: <95967@nixpkgs.nixlore.dev>
References: <95967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95967#issuecomment-678714785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to mention that 90% of your configuration is superfluous because enabling `gnome3.enable` or `flashback.enableMetacity` (or any flashback config) brings in the base gnome configuration. 

So you don't need
```
services.gnome3.gnome-keyring.enable = true;
services.gnome3.evolution-data-server.enable = true;
services.gnome3.core-os-services.enable = true;
services.gnome3.core-shell.enable = true;
services.gnome3.core-utilities.enable = true;
services.gnome3.glib-networking.enable = true;
services.gnome3.gnome-initial-setup.enable = true;
services.gnome3.gnome-settings-daemon.enable = true;
services.gnome3.gnome-user-share.enable = true;
services.gnome3.gnome-keyring.enable = true;
services.gnome3.evolution-data-server.enable = true;
services.gnome3.core-os-services.enable = true;
services.gnome3.core-shell.enable = true;
services.gnome3.core-utilities.enable = true;
services.gnome3.glib-networking.enable = true;
services.gnome3.gnome-initial-setup.enable = true;
services.gnome3.gnome-settings-daemon.enable = true;
services.gnome3.gnome-user-share.enable = true;
