From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.3.3 -> 7.3.4
Date: Wed, 25 Nov 2020 09:06:20 +0000
Message-ID: <104794.c733569293@nixpkgs.nixlore.dev>
In-Reply-To: <104794@nixpkgs.nixlore.dev>
References: <104794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104794#issuecomment-733569293
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz do you have an idea why ofborg is failing like this (https://logs.nix.ci/?key=nixos/nixpkgs.104794&attempt_id=07f48470-5654-4b14-8c2f-2757606a823a):

```
hash mismatch in fixed-output derivation '/nix/store/sg9dnqkz9xlkx99ciw8ax5m09sgwkv2h-grafana-7.3.4.linux-amd64.tar.gz':
  wanted: sha256:0icwxikan1bmvj0a708g34lky6cvl0mvmcgx3ihc9fpj2qgxlrgv
  got:    sha256:1fmfscfbdg2wdzf5fbad83pln4azy2y3fcghcanafkvqr2vv4hwk
```

When I run `nix-build /nix/store/20s301v70807fq8cs1ig243qsw9539cy-grafana-7.3.4.linux-amd64.tar.gz.drv --check` I don't have a hash-mismatch though.
