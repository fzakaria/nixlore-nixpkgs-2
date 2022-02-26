From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad-dbus: unbreak
Date: Sat, 26 Feb 2022 09:28:02 +0000
Message-ID: <161930.rc815290822@nixpkgs.nixlore.dev>
In-Reply-To: <161930.r894392059@nixpkgs.nixlore.dev>
References: <161930@nixpkgs.nixlore.dev> <161930.r894392059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161930#discussion_r815290822
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -360,6 +360,7 @@ self: super: {
>    WebBits = dontCheck super.WebBits;                    # http://hydra.cryp.to/build/499604/log/raw
>    webdriver = dontCheck super.webdriver;
>    webdriver-angular = dontCheck super.webdriver-angular;
> +  xmonad-dbus = dontCheck super.xmonad-dbus; # https://hydra.nixos.org/build/128665302/nixlog/3 it requires a dbus session for tests

This should go into `configuration-nix.nix`.
