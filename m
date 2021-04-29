From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/gnupg-ccid: init udev rules
Date: Thu, 29 Apr 2021 01:16:23 +0000
Message-ID: <121085.rc622671900@nixpkgs.nixlore.dev>
In-Reply-To: <121085.patch.58a85eb2224d@nixpkgs.nixlore.dev>
References: <121085@nixpkgs.nixlore.dev> <121085.patch.58a85eb2224d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121085#discussion_r622671900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gpgsmartcards.nix b/nixos/modules/hardware/gpgsmartcards.nix
> @@ -0,0 +1,39 @@
> [...]
> +# https://www.gnupg.org/howtos/card-howto/en/gnupg-ccid.rules
> +# https://www.gnupg.org/howtos/card-howto/en/gnupg-ccid
> +
> +# but then: https://dev.gnupg.org/T5409
> +# https://salsa.debian.org/debian/gnupg2/-/blob/debian/main/debian/scdaemon.udev
> +
> +# per https://man7.org/linux/man-pages/man1/dh_installudev.1.html
> +# it looks like the default level prefix is 60-...

I think it wouldn't hurt to add a sentence or two about the links.
