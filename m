From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ActivityWatch
Date: Sat, 21 May 2022 22:07:40 +0000
Message-ID: <97379.c1133775302@nixpkgs.nixlore.dev>
In-Reply-To: <97379@nixpkgs.nixlore.dev>
References: <97379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97379#issuecomment-1133775302
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, lots of time has past but I've got a local derivation working now. Haven't had the time to look into how to create a service that can be uploaded to nixpkgs, but this works locally with `(pkgs.callPackage ./activitywatch {})` (assuming the zip contents exist in `./activitywatch`.

Hopefully this is enough for anyone Nix-knowledgeable to package this into something sensible? Otherwise I might be able to do it in a few more months... :) 

[aw.zip](https://github.com/NixOS/nixpkgs/files/8748413/aw.zip):
- default.nix
- yarn.lock
- yarn.nix

Note: Unlike @jtojnar's derivation, this uses the python server. Uses `yarn2nix` though - not sure how well that plays with "which will require replacing npmlock2nix by something to avoid IFD".
