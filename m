From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listadmin: init at 2.73
Date: Thu, 12 Aug 2021 08:24:22 +0000
Message-ID: <133596.c897445509@nixpkgs.nixlore.dev>
In-Reply-To: <133596@nixpkgs.nixlore.dev>
References: <133596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133596#issuecomment-897445509
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a shot, cargo-culting the `sieve-connect` package by @dasJ, but when running the program I am stuck with
```
~/build/nixpkgs/pkgs $ nix-shell -p listadmin -I nixpkgs=~/build/nixpkgs --run listadmin
fetching data for XXX@lists.nomeata.de ... 
ERROR: fetching https://lists.nomeata.de/mailman/admindb/XXX
ERROR: 501 Protocol scheme 'https' is not supported (LWP::Protocol::https not installed) -- skipping list
```
despite me adding `LWPProtocolhttps` to the `PERL5LIB`.

Any advice from a perl/nixos expert?
