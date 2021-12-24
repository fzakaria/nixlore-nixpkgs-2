From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: init at 0.2.10
Date: Fri, 24 Dec 2021 15:10:00 +0000
Message-ID: <149382.rc775037681@nixpkgs.nixlore.dev>
In-Reply-To: <149382.patch.350a0bc28bf4@nixpkgs.nixlore.dev>
References: <149382@nixpkgs.nixlore.dev> <149382.patch.350a0bc28bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149382#discussion_r775037681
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

Too long description. This field should be short (and not duplicate the package name). Use an additional longDescription field for long descriptions.
