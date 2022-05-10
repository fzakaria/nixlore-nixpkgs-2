From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datree: 0.15.22 -> 1.4.4
Date: Tue, 10 May 2022 13:26:54 +0000
Message-ID: <172311.c1122392904@nixpkgs.nixlore.dev>
In-Reply-To: <172311@nixpkgs.nixlore.dev>
References: <172311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172311#issuecomment-1122392904
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a hash mismatch, but interestingly it is different from the one ofborg has.
My mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/7dqgq851ailpccnhi3vssibzc66vg0jc-datree-1.4.4-go-modules.drv':
         specified: sha256-nUu2xMFi1y6kkB076Bm+ZwFWh5ccyYy+wCP585zWGRw=
            got:    sha256-GqE/f5htud5d29FFX1CDi/6E4grXV5xrVH2sT3+px+8=
error: 1 dependencies of derivation '/nix/store/9rfys7p9wrjak4xjdcldvid5l8zaawdk-datree-1.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/va5aj7mp112zd4j0wyxhz979rwy3lryq-review-shell.drv' failed to build
```
ofborg's mismatch:
```
hash mismatch in fixed-output derivation '/nix/store/1jv3l61wb3br61yc2lf45ry1y4cyv5ck-datree-1.4.4-go-modules':
  wanted: sha256:070rssfg7y93q2z8rj8wjy3mc0b7pqcyhfqxj2j2xmv2q72bcjwx
  got:    sha256:1vy7m5zlzb3xaimrqmyp1bi89zlbhd85yifivdfxxfbdk1zkz88s
cannot build derivation '/nix/store/9rfys7p9wrjak4xjdcldvid5l8zaawdk-datree-1.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9rfys7p9wrjak4xjdcldvid5l8zaawdk-datree-1.4.4.drv' failed
```
