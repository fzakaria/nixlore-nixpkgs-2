From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Fri, 13 May 2022 22:06:53 +0000
Message-ID: <172749.c1126543705@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1126543705
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened a PR to hopefully fix the Lua dependency issues with SILE.

I can't make out what is going on with libtexpdf in these builds. Where Nix puts stuff and why sometimes is a bit opaque to me.

I would like to fully split those upstrem so libtexpdf is distributed on it's own in a separate package and SILE just dependends on it. The install code is currently quite scrambled, but it works fine installed outside of Nix's path manipulations.
