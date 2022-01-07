From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Fri, 07 Jan 2022 09:37:22 +0000
Message-ID: <140429.rc780134906@nixpkgs.nixlore.dev>
In-Reply-To: <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r780134906
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -168,12 +168,35 @@ in
> [...]
> +        "org.gnome.SettingsDaemon.Smartcard.target"
> +        "org.gnome.SettingsDaemon.Sound.target"
> +        "org.gnome.SettingsDaemon.UsbProtection.target"
> +        "org.gnome.SettingsDaemon.Wacom.target"
> +        "org.gnome.SettingsDaemon.Wwan.target"
> +        "org.gnome.SettingsDaemon.XSettings.target"
> +      ];
> +

Maybe this can fix the media key issue (cc @davidak) but I am not sure if this is the correct place to put this... Shall this included in upstream (cc @davidmhewitt)?
