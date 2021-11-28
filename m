From: "chapa" <chapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rofi-calc is broken (edit: how to install rofi-calc)
Date: Sun, 28 Nov 2021 23:41:04 +0000
Message-ID: <112938.c981175654@nixpkgs.nixlore.dev>
In-Reply-To: <112938@nixpkgs.nixlore.dev>
References: <112938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112938#issuecomment-981175654
X-GitHub-Login: chapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luc65r @albakham I aggree with @jdupak, it's really non trivial to have to install a package this way.

Especially since when you go to the sources of `rofi` you will not find any mention of this `plugin` attribute (because it stands in [wrapper.nix](https://github.com/NixOS/nixpkgs/blob/f4a5fb66058a6b5a1efa57f78b039b7bd9c44215/pkgs/applications/misc/rofi/wrapper.nix))
