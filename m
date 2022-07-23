From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 10:49:34 +0000
Message-ID: <182218.rc928109271@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928109271
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1509,7 +1510,7 @@ mapAliases ({
>    xmonad_log_applet_gnome3 = throw "'xmonad_log_applet_gnome3' has been renamed to/replaced by 'xmonad_log_applet'"; # Converted to throw 2022-02-22
>    xmpp-client = throw "xmpp-client has been dropped due to the lack of maintanence from upstream since 2017"; # Added 2022-06-02
>    xmpppy = throw "xmpppy has been removed from nixpkgs as it is unmaintained and python2-only";
> -  xp-pen-g430 = pentablet-driver; # Added 2020-05-03
> +  xp-pen-g430 = xp-pen-g430-driver; # Changed to xp-pen-g430-driver 2022-06-23

The comment shouldn't be updated here. Seeing how the entry was made in 2020, i also think it can be moved to a `throw`.
