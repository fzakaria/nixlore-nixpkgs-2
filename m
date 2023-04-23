From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memory leak when building: cargo-geiger
Date: Sun, 23 Apr 2023 20:32:29 +0000
Message-ID: <227644.c1519149926@nixpkgs.nixlore.dev>
In-Reply-To: <227644@nixpkgs.nixlore.dev>
References: <227644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227644#issuecomment-1519149926
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep i just set up a registry for the master branch and build the new version with
```sh
nix build master#cargo-geiger --rebuild
```
and no memory overload, so that fixed it
gonna try to build 0.11.5 and 6 without nix now
