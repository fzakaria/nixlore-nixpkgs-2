From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gdk-pixbuf support avif
Date: Sat, 31 Oct 2020 11:21:34 +0000
Message-ID: <102189.c719920164@nixpkgs.nixlore.dev>
In-Reply-To: <102189@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189#issuecomment-719920164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the docs mention the module https://github.com/NixOS/nixpkgs/blob/1ecc5c7760b6961327377f2473db2538359da358/nixos/modules/services/x11/gdk-pixbuf.nix#L11-L25, we would need to make `wrapGAppsHook` do that and include the cache file in each derivation using `wrapGAppsHook`.
