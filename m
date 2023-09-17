From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: allow json includes with kea syntax
Date: Sun, 17 Sep 2023 21:38:25 +0000
Message-ID: <255742.c1722574910@nixpkgs.nixlore.dev>
In-Reply-To: <255742@nixpkgs.nixlore.dev>
References: <255742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255742#issuecomment-1722574910
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly a fan of this syntax either, all things considered, and it would be better to document an example with using a custom generator in conjunction with the `configFile` option.
Did just that in my private configs:
https://github.com/arachnist/nibylandia/blob/a9657f5ce6c23ba2cc01dfcd94ce1e000e6d288b/nixos/scylla/configuration.nix#L3-L13
https://github.com/arachnist/nibylandia/blob/a9657f5ce6c23ba2cc01dfcd94ce1e000e6d288b/nixos/scylla/configuration.nix#L320-L356C5

This kludge isn't worth inflicting on the general Nix community.
