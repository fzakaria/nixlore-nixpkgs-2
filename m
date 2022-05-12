From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkstat: Fix build on darwin
Date: Thu, 12 May 2022 15:37:53 +0000
Message-ID: <172662.c1125146268@nixpkgs.nixlore.dev>
In-Reply-To: <172662@nixpkgs.nixlore.dev>
References: <172662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172662#issuecomment-1125146268
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed with:
```
trying https://github.com/emikulic/darkstat/commit/d2fd232e1167dee6e7a2d88b9ab7acf2a129f697.diff
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   319  100   319    0     0   9430      0 --:--:-- --:--:-- --:--:--  9666
hash mismatch in fixed-output derivation '/nix/store/k72si8c2ljmbx4sng28ps194zjw35a3l-d2fd232e1167dee6e7a2d88b9ab7acf2a129f697.diff':
  wanted: sha256:0hcj4c6nh634lalsq20flbzx6r0xsijqhrs936ap972ssjv65mxn
  got:    sha256:0z5mpyc0q65qb6cn4xcrxl0vx21d8ibzaam5kjyrcw4icd8yg4jb
cannot build derivation '/nix/store/qsw091by364kj57cka2baym32wn85jhb-darkstat-3.0.719.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qsw091by364kj57cka2baym32wn85jhb-darkstat-3.0.719.drv' failed
```
```
nix-prefetch-url https://github.com/emikulic/darkstat/commit/d2fd232e1167dee6e7a2d88b9ab7acf2a129f697.diff
path is '/nix/store/8h4b9wc968xv1vhm94lcvcsvv32ikr59-d2fd232e1167dee6e7a2d88b9ab7acf2a129f697.diff'
0hcj4c6nh634lalsq20flbzx6r0xsijqhrs936ap972ssjv65mxn
```
What? Am I missing something? 

*edit*: whatever, I just updated the hash and force pushed
