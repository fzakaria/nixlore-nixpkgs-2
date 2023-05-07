From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qutebrowser: enable cross compilation
Date: Sun, 07 May 2023 09:14:47 +0000
Message-ID: <230171.c1537366607@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171#issuecomment-1537366607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git rev-parse HEAD
0cc380b17df1570a236146c189d646944e5d3c1d
$ nix-instantiate . -A pkgsCross.aarch64-multiplatform.qutebrowser
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/ywc7a2vljhp7fwdsziypvm25f9qvrc5x-qutebrowser-2.5.3-aarch64-unknown-linux-gnu.drv
$ nix-build /nix/store/ywc7a2vljhp7fwdsziypvm25f9qvrc5x-qutebrowser-2.5.3-aarch64-unknown-linux-gnu.drv
/nix/store/qpd4dynlmfq1zy2fi4vh8ddgv3mffans-qutebrowser-2.5.3-aarch64-unknown-linux-gnu
```

@ofborg build pkgsCross.aarch64-multiplatform.qutebrowser
