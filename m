From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crystal:_1.2.2_=E2=86=92_1.3.2?=
Date: Wed, 26 Jan 2022 17:51:29 +0000
Message-ID: <156882.c1022443628@nixpkgs.nixlore.dev>
In-Reply-To: <156882@nixpkgs.nixlore.dev>
References: <156882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156882#issuecomment-1022443628
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dinko-pehar, I normally use something like:

```
env NIX_PATH="nixpkgs=$PWD" nix-shell -p crystal_1_3
```

for testing, hope it helps. (On the root of the repo with the changes checked out)

Thanks for the merge request. :3
