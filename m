From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Wed, 23 Nov 2022 00:05:23 +0000
Message-ID: <201248.rc1029925131@nixpkgs.nixlore.dev>
In-Reply-To: <201248.rc1029886007@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.rc1029886007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029925131
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # usr/share/doc/kyodialog/changelog.gz
> +  # usr/share/kyocera9.2/Python/PyPDF3-1.0.1/*
> +  # etc/xdg/autostart/knmd.desktop
> +  # etc/dbus-1/system.d/com.kyocera.knm.conf
> +
> +  meta = with lib; {
> +    description = "CUPS drivers for several Kyocera printers";
> +    homepage = "https://www.kyoceradocumentsolutions.com";

I retrieved the download URL for `src` via the driver search in the [download center](https://www.kyoceradocumentsolutions.com/download/index_en.html) for a [specific printer model (TASKalfa 5053ci)](https://www.kyoceradocumentsolutions.com/download/model_en.html?r=116&s=2&m=82&p=17), but I couldn't find a generic page for the drivers. 

[This](https://aur.archlinux.org/packages/kyocera-cups) ArchLinux pkg uses the download center URL.

Should I use one of them for `meta.homepage`?
