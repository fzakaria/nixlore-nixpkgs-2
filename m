From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:14:22 +0000
Message-ID: <261006.rc1359293693@nixpkgs.nixlore.dev>
In-Reply-To: <261006@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359293693
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/vencorddesktop.desktop b/pkgs/by-name/ve/vesktop/vencorddesktop.desktop
> @@ -0,0 +1,11 @@
> [...]
> +Terminal=false
> +Type=Application
> +Icon=vencorddesktop
> +StartupWMClass=Vesktop
> +GenericName=Internet Messenger
> +Categories=Network;
> +Keywords=discord;vencord;electron;chat;
> +WMClass=VencordDesktop

Why not use `makeDesktopItem`?
