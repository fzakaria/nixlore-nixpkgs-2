From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.dns = systemd-resolved fails because of dbus
Date: Sat, 15 Jul 2023 15:22:10 +0000
Message-ID: <243565.c1636799942@nixpkgs.nixlore.dev>
In-Reply-To: <243565@nixpkgs.nixlore.dev>
References: <243565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243565#issuecomment-1636799942
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so apparently I needed `services.resolved.enable = true;`. Leaving this open since it might make sense for network manager to enable or assert if not enabled ?
