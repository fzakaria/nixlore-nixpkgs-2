From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Tue, 02 Jun 2020 18:27:22 +0000
Message-ID: <89310.c637726656@nixpkgs.nixlore.dev>
In-Reply-To: <89310@nixpkgs.nixlore.dev>
References: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310#issuecomment-637726656
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing vendor.patch files?
```
% git show && grep vendor.patch . -r                                                                       ~/nixpkgs
commit 467ce5a9f45aaf96110b41eb863a56866e1c2c3c (HEAD -> master, origin/master, origin/HEAD)
Merge: aabcd40fdc2 5f2eb9ae102
Author: Lassulus <github@lassul.us>
Date:   Tue Jun 2 20:00:15 2020 +0200

    Merge pull request #88929 from geistesk/hash_extender-20200324
    
    hash_extender: 2017-04-10 -> unstable-2020-03-24

./pkgs/tools/misc/peep/default.nix:  cargoPatches = [ ./0001-Add-Cargo.lock-by-running-cargo-vendor.patch ];
Binary file ./.git/index matches
```
