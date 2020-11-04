From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latte-dock broken after update
Date: Wed, 04 Nov 2020 03:05:16 +0000
Message-ID: <101756.c721485848@nixpkgs.nixlore.dev>
In-Reply-To: <101756@nixpkgs.nixlore.dev>
References: <101756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101756#issuecomment-721485848
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this after upgrading to 20.09. Fixed by building with `libsForQt512`; I guess `unstable` is ahead of 20.09 there.
```
latte-dock = pkgs.libsForQt512.callPackage <nixpkgs/pkgs/applications/misc/latte-dock> {};
```
