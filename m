From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-signald: init at 0.11.0
Date: Sat, 30 Jul 2022 01:12:05 +0000
Message-ID: <183590.rc933701992@nixpkgs.nixlore.dev>
In-Reply-To: <183590.rc933695084@nixpkgs.nixlore.dev>
References: <183590@nixpkgs.nixlore.dev> <183590.rc933695084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183590#discussion_r933701992
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
> +  PKG_CONFIG_PURPLE_DATADIR = "${placeholder "out"}/share";
> +
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hoehermann/libpurple-signald";
> +    description = "Signald plugin for Pidgin";

Thank you for the feedback!
