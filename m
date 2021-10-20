From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Cubieboard2 build
Date: Wed, 20 Oct 2021 00:59:26 +0000
Message-ID: <142274.r783907715@nixpkgs.nixlore.dev>
In-Reply-To: <142274@nixpkgs.nixlore.dev>
References: <142274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142274#pullrequestreview-783907715
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran:

```
 $ nix-build -A pkgsCross.armv7l-hf-multiplatform.ubootCubieboard2
```

Output is as expected for an Allwinner board.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
