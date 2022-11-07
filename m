From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,doc: use networkmanager and nmtui on the non-graphical installer for better UX
Date: Mon, 07 Nov 2022 22:16:30 +0000
Message-ID: <199777.rc1015952968@nixpkgs.nixlore.dev>
In-Reply-To: <199777.patch.379fb7b346b2@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev> <199777.patch.379fb7b346b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777#discussion_r1015952968
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -161,49 +161,13 @@ so even in a non-graphical session. If you prefer to configure the
> [...]
> +On the minimal installer, the configuration must be perfomed on the
> +command line. To configure the wifi, first start the NetworkManager
> +with `sudo systemctl start NetworkManager`, then run
> +`sudo nmtui connect` to guide you through the process.
> 
> -you can now leave `wpa_cli` by typing `quit`.
> +For enterprise networks, for example *eduroam*, instead use the more
> +complete `sudo nmtui` interface to configure the Wifi.

Wifi -> wifi? Or go all-in with `Wi-Fi`?
