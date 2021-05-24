From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Mon, 24 May 2021 14:41:01 +0000
Message-ID: <123900.c847088592@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-847088592
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional digging on the checksums:

```
$ nix-hash --to-base16 --type sha256 0kcq7zwgbp465lx7p80l5xc50xdmydq32djzis0973hxlkgliiq6
06c748dfa41d8e93808e5f363170f3b57550582f14a07b3a2d86dcf5f83f984d

$ nix-hash --to-base16 --type sha256 1n3gyhrnmg9rl0hif83cw6cmfl733rw83ghpy1m5vz42h5qcxb2q
58acce708182fc5d6af017be81781ee3505799e16c201721a039bd6a33f46fd8
```

The first one matches official checksums:
https://get.pulumi.com/releases/sdk/pulumi-3.3.0-checksums.txt
