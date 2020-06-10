From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor-Browser does not build
Date: Wed, 10 Jun 2020 19:33:51 +0000
Message-ID: <90081.c642213744@nixpkgs.nixlore.dev>
In-Reply-To: <90081@nixpkgs.nixlore.dev>
References: <90081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90081#issuecomment-642213744
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce. I tried downloading  https://dist.torproject.org/torbrowser/9.5/tor-browser-linux64-9.5_en-US.tar.xz from 2 different locations, and both came back with `sha256sum` returning `08fca06954b1119291b1d298f59683e9b44bd428db1215a3c562f337bff88e50`, and
```
nix-hash --type sha256 --flat --to-base32 08fca06954b1119291b1d298f59683e9b44bd428db1215a3c562f337bff88e50
0l4fz2zkgwv2qniia4nv53a4pd79hfbgb66jn68r44diails1z08
```

Please verify your connection and try downloading again.
