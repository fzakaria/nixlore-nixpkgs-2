From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alias: remove deprecations from 2020/2021
Date: Mon, 06 Jun 2022 09:03:40 +0000
Message-ID: <176108.rc889958949@nixpkgs.nixlore.dev>
In-Reply-To: <176108.patch.901083eb3e3a@nixpkgs.nixlore.dev>
References: <176108@nixpkgs.nixlore.dev> <176108.patch.901083eb3e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176108#discussion_r889958949
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1451,28 +1189,24 @@ mapAliases ({
> [...]
>    xfce4-14 = xfce;
>    xfceUnstable = xfce4-14; # Added 2019-09-17
>    xineLib = xine-lib; # Added 2021-04-27
>    xineUI = xine-ui; # Added 2021-04-27
>    xmonad_log_applet_gnome3 = throw "'xmonad_log_applet_gnome3' has been renamed to/replaced by 'xmonad_log_applet'"; # Converted to throw 2022-02-22
>    xmpp-client = throw "xmpp-client has been dropped due to the lack of maintanence from upstream since 2017"; # Added 2022-06-02
>    xmpppy = throw "xmpppy has been removed from nixpkgs as it is unmaintained and python2-only";
> -  xp-pen-g430 = pentablet-driver; # Added 2020-05-03

I think it is better to keep this alias.
