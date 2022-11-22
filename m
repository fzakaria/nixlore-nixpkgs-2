From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Tue, 22 Nov 2022 22:42:01 +0000
Message-ID: <201248.rc1029886007@nixpkgs.nixlore.dev>
In-Reply-To: <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029886007
X-GitHub-Login: SuperSandro2000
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

Do we have a subpage that is not as generic?
