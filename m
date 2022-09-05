From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5+XMonad option missing in login manager
Date: Mon, 05 Sep 2022 05:18:33 +0000
Message-ID: <150741.c1236549176@nixpkgs.nixlore.dev>
In-Reply-To: <150741@nixpkgs.nixlore.dev>
References: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741#issuecomment-1236549176
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that will work, because the xmonad derivative is custom-made inside of the xmonad config:

https://github.com/NixOS/nixpkgs/blob/45b92369d6fafcf9e462789e98fbc735f23b5f64/nixos/modules/services/x11/window-managers/xmonad.nix#L8-L38

So it will have a different hash than `haskellPackages.xmonad`
