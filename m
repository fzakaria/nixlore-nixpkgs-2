From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 13 Dec 2022 07:17:30 +0000
Message-ID: <175649.c1347847767@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1347847767
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims 238a6053c43f7ac2e3dcc3d3c7f29f1e0c0be589 `stdenv: support opt-in __structuredAttrs` broke `ronn`:

```
$ nix build -f. ronn
/nix/store/rnd3ck83nkh6civlh8kfmfxzl8aysdbh-stdenv-linux/setup: line 347: declare: `0=/nix/store/g88x9az6zamw9axgwadrfddqn22hanr2-ronn-gems': not a valid identifier
```
