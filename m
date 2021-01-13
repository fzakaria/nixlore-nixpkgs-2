From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.5.0 -> 0.5.9
Date: Wed, 13 Jan 2021 10:05:07 +0000
Message-ID: <109260.c759343750@nixpkgs.nixlore.dev>
In-Reply-To: <109260@nixpkgs.nixlore.dev>
References: <109260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109260#issuecomment-759343750
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```$ nix-env -f /home/ymatsiuk/.cache/nixpkgs-review/pr-109260/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
fluxcd (0.5.0 → 0.5.9)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/ymatsiuk/.cache/nixpkgs-review/pr-109260/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/109260

1 package built:
fluxcd
```
