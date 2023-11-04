From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unlocking of keyring from greetd
Date: Sat, 04 Nov 2023 22:05:27 +0000
Message-ID: <246197.c1793565960@nixpkgs.nixlore.dev>
In-Reply-To: <246197@nixpkgs.nixlore.dev>
References: <246197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246197#issuecomment-1793565960
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`security.pam.services.greetd.enableGnomeKeyring = true` works just fine for me, although IMO forcing people to do this manually is quite dumb — I would propose to enable this if `services.gnome.gnome-keyring.enable` is set to true.

EDIT: Made a quick PR to fix this as it is literally just one line
