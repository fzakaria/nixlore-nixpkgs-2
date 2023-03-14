From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix support for dbus-broker
Date: Tue, 14 Mar 2023 19:10:26 +0000
Message-ID: <221201.c1468683605@nixpkgs.nixlore.dev>
In-Reply-To: <221201@nixpkgs.nixlore.dev>
References: <221201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221201#issuecomment-1468683605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this will make it [support both](https://gitlab.gnome.org/GNOME/at-spi2-core/-/blob/5ded5022d0d542273ef6dcf2f24874c6a32e9a0c/bus/at-spi-bus-launcher.c#L580-585) so sounds good to me. We also have `systemdMinimal` but not sure if it is worth it here.
