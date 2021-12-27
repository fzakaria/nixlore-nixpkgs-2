From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tor-browser-bundle-bin`: error: hash mismatch in Russia
Date: Mon, 27 Dec 2021 00:57:27 +0000
Message-ID: <152281.c1001270263@nixpkgs.nixlore.dev>
In-Reply-To: <152281@nixpkgs.nixlore.dev>
References: <152281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152281#issuecomment-1001270263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround I'd manually add the source from the alternate location to my store.

```sh
nix-prefetch-url "https://tor.eff.org/dist/torbrowser/11.0.3/tor-browser-linux64-11.0.3_en-US.tar.xz"
```
