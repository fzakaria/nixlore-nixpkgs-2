From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: 2023.617.0 -> 2023.621.0
Date: Wed, 21 Jun 2023 15:03:18 +0000
Message-ID: <238967.c1601007669@nixpkgs.nixlore.dev>
In-Reply-To: <238967@nixpkgs.nixlore.dev>
References: <238967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238967#issuecomment-1601007669
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-darwin:
```shell
$ nix run nixpkgs#nixpkgs-review -- pr 238967
1 package built:
osu-lazer-bin
```

on x86_64-linux:
```shell
$ nix run nixpkgs#nixpkgs-review -- pr 238967
2 packages built:
osu-lazer osu-lazer-bin
```
