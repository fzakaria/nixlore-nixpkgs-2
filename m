From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 5.13.0 -> 5.14.0
Date: Wed, 22 Sep 2021 13:15:54 +0000
Message-ID: <136701.c924920542@nixpkgs.nixlore.dev>
In-Reply-To: <136701@nixpkgs.nixlore.dev>
References: <136701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136701#issuecomment-924920542
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`iproute_mptcp` seems to fail patching here in `staging` and `staging-next`

```
$ nix-build -A iproute_mptcp
this derivation will be built:
  /nix/store/r46vyxaml48xi3frzwaxxj0k0my81r3j-iproute_mptcp-0.95.drv
building '/nix/store/r46vyxaml48xi3frzwaxxj0k0my81r3j-iproute_mptcp-0.95.drv'...
unpacking sources
unpacking source archive /nix/store/j8lrhrhnryw0afvffk99h4rij9ca6ydq-source
source root is source
patching sources
applying patch /nix/store/81fk97qrgpv21wniphr4yqj2jpb299sx-?id=a3272b93725a406bc98b67373da67a4bdf6fcdb0
patching file configure
Hunk #1 FAILED at 518.
1 out of 1 hunk FAILED -- saving rejects to file configure.rej
```
