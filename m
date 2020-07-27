From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave fails to commit changes to dconf
Date: Mon, 27 Jul 2020 21:44:23 +0000
Message-ID: <92319.c664654118@nixpkgs.nixlore.dev>
In-Reply-To: <92319@nixpkgs.nixlore.dev>
References: <92319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92319#issuecomment-664654118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not install it but add it to `services.dbus.packages`. `programs.dconf.enable = true;` will do that for you.

See https://github.com/NixOS/nixpkgs/issues/73880#issuecomment-557490704 for more info.
