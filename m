From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: go-modules -> goModules
Date: Sun, 23 Jul 2023 16:27:36 +0000
Message-ID: <242905.c1646882688@nixpkgs.nixlore.dev>
In-Reply-To: <242905@nixpkgs.nixlore.dev>
References: <242905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242905#issuecomment-1646882688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tinygo.goModules` fails with
```
error: illegal path references in fixed-output derivation '/nix/store/06v7rn03bgsnzvv89dn8i2a6kap1fijl-tinygo-0.26.0-goModules.drv'
```
on master and staging-next


This PR didn't cause any issues, but instead exposed buggy behavior in new go versions
