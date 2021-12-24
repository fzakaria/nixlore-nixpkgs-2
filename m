From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: init at 0.2.10
Date: Fri, 24 Dec 2021 19:24:41 +0000
Message-ID: <149382.rc775070377@nixpkgs.nixlore.dev>
In-Reply-To: <149382.rc775037681@nixpkgs.nixlore.dev>
References: <149382@nixpkgs.nixlore.dev> <149382.rc775037681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149382#discussion_r775070377
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woeusb-ng/default.nix b/pkgs/tools/misc/woeusb-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    # the maintainer suggested splitting the package into two packages, therefore the gui is removed
> +    rm $out/bin/woeusbgui
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "WoeUSB-ng is a simple tool that enable you to create your own usb stick windows installer from an iso image or a real DVD. This is a rewrite of original WoeUSB.";

I think I would have used this (copied right from the homepage): `A Linux program to create a Windows USB stick installer from a real Windows DVD or image`.
