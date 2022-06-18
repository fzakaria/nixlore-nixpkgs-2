From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 18 Jun 2022 06:37:01 +0000
Message-ID: <175197.rc900706035@nixpkgs.nixlore.dev>
In-Reply-To: <175197.rc889592019@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.rc889592019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r900706035
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/swaysettings/default.nix b/pkgs/tools/system/swaysettings/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +                  pantheon.granite
> +                  libxml2
> +                  accountsservice
> +                  gobject-introspection
> +                  dbus
> +                  ];
> +
> +  meta = with pkgs.lib; {

Corrected
