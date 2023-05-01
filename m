From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-touchpad-switch: init at 1.0.7
Date: Mon, 01 May 2023 09:10:58 +0000
Message-ID: <229145.rc1181476119@nixpkgs.nixlore.dev>
In-Reply-To: <229145.rc1181330683@nixpkgs.nixlore.dev>
References: <229145@nixpkgs.nixlore.dev> <229145.rc1181330683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229145#discussion_r1181476119
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix b/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/usr/share/gdm/greeter/autostart
> +    mv tuxedo-touchpad-switch $out/bin/tuxedo-touchpad-switch
> +    mv /build/source/res/tuxedo-touchpad-switch-lockfile $out/etc/tuxedo-touchpad-switch-lockfile
> +    mv /build/source/res/99-tuxedo-touchpad-switch.rules $out/lib/udev/rules.d/99-tuxedo-touchpad-switch.rules
> +    mv /build/source/res/tuxedo-touchpad-switch.desktop $out/usr/share/gdm/greeter/autostart/tuxedo-touchpad-switch.desktop
> +    cp $out/usr/share/gdm/greeter/autostart/tuxedo-touchpad-switch.desktop $out/etc/xdg/autostart/
> +  '';

Thank you for your feedback! As a tuxedo laptop owner, I'm currently testing the changes you mentioned, but haven't had the chance to complete testing yet. I appreciate you mentioning the need for a NixOS module, and I will keep this in mind during further testing. Thank you again for your help!
