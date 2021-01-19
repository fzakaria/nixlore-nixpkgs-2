From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Tue, 19 Jan 2021 11:31:33 +0000
Message-ID: <109479.c762783866@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-762783866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what’s wrong with the Greek letters in the file paths?

The darwin file system has probably a problem with it. You can skip the tests or mark the package broken on darwin.

You probably need to pass --unpack to nix-prefetch-url

```
 ➜ nix-prefetch-url https://github.com/coq/coq/archive/V8.13.0.zip
[8.5 MiB DL]
path is '/nix/store/zz3jqwj5kp0samxv3yb48vvg9v3id7w2-V8.13.0.zip'
0v7aw4iq592khdx54jb0jx78fnab45m1lj1rpjj160ycywmlmg9g


 ➜ nix-prefetch-url https://github.com/coq/coq/archive/V8.13.0.zip --unpack
unpacking...
[8.5 MiB DL]
path is '/nix/store/a7h7ym385f3kw62csx2rmy8zghbgmp4b-V8.13.0.zip'
1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifi
```
