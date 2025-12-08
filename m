From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 08 Dec 2025 06:21:58 +0000
Message-ID: <216245.c3625203537@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3625203537
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to mention, I tried executing `howdy-gtk` just to try in a `nixpkgs-review` shell and I got the following after entering my password in a popup by polkit for authentification : `Error executing /nix/store/9czwf59hwcvgissaw2kzrakdnsj1sgfk-howdy-3.0.0/lib/howdy-gtk/init.py: Permission denied`
> 
> Maybe a proper way to test this PR would be to use the module/import it and configure it properly, instead of testing inside the `nix-shell` env.

I added this PR as input to my flake and I get the same error also I am not sure if I need to add more then `services.howdy.enable = true` for it to start working with pam.
