From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraforming: init at 0.18.0
Date: Sat, 27 Mar 2021 18:24:30 +0000
Message-ID: <117731.c808782363@nixpkgs.nixlore.dev>
In-Reply-To: <117731@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731#issuecomment-808782363
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. It failed when I ran it via nix-review but it worked when I did it with `nix-build`. I'm using a pristine Mac that does not have any configurations beyond the initial single-user installation.

```
building '/nix/store/z53kh7p1nxzvd1is7b99ia8256qgxprz-terraforming-0.18.0.drv'...
/nix/store/bsd4slhza38cz24zvyyrsa2v1p00iq76-terraforming-0.18.0
yl@MacBook-Pro nixpkgs % ./result/bin/terraforming
[...]
```
