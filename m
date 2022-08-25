From: "bor0" <bor0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Thu, 25 Aug 2022 18:04:14 +0000
Message-ID: <161278.c1227598166@nixpkgs.nixlore.dev>
In-Reply-To: <161278@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#issuecomment-1227598166
X-GitHub-Login: bor0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
bash-5.1# nix-build /work/default.nix
...

/nix/store/ycpsvd5fi4yryz904m2d6hjs9zmvbbh9-demo-img-1.0
bash-5.1# ls result/
demo_1.0.raw
bash-5.1# sha256sum result/demo_1.0.raw
4fe5cb3ceabf8eae59b5cccda64ea380fc3ce1406bd1584551fff418246c5fff  result/demo_1.0.raw
```
