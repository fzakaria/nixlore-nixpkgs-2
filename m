From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Sun, 27 Feb 2022 18:29:35 +0000
Message-ID: <147329.c1053639515@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-1053639515
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the option was recently renamed from `nix.autoOptimiseStore` to `nix.settings.auto-optimise-store` (#139075). You may have the old option name, or you may have run `nix-store --optimize` manually with or without the option. Exactly how this happened on your system isn’t important. The point is that hard links do not and cannot exist in Nix packages. You can run the commands I demonstrated inside a fresh instance of the `nixos/nix` Docker container if you don’t believe me.
