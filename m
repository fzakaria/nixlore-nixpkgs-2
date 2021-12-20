From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix: 2.4 -> 2.5.1
Date: Mon, 20 Dec 2021 19:40:30 +0000
Message-ID: <151419.c998216870@nixpkgs.nixlore.dev>
In-Reply-To: <151419@nixpkgs.nixlore.dev>
References: <151419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151419#issuecomment-998216870
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to land this, but I suggest we, in the next release, just get rid of `nix_2_x` attrs altogether given the new release scheme.

We should have `nix_2_3`, `nix-unstable` (unfortunately named `nixUnstable`), and `nix-stable` aka. `nix`. Otherwise we'll have an billion Nix packages soon.
