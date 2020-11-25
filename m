From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.3.3 -> 7.3.4
Date: Wed, 25 Nov 2020 09:19:31 +0000
Message-ID: <104794.c733577077@nixpkgs.nixlore.dev>
In-Reply-To: <104794@nixpkgs.nixlore.dev>
References: <104794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104794#issuecomment-733577077
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just managed to get the same hash as ofborg on a hetzner server in helsinki:
```
$ nix-prefetch-url https://dl.grafana.com/oss/release/grafana-7.3.4.linux-amd64.tar.gz
[51.5 MiB DL]
path is '/nix/store/sg9dnqkz9xlkx99ciw8ax5m09sgwkv2h-grafana-7.3.4.linux-amd64.tar.gz'
1fmfscfbdg2wdzf5fbad83pln4azy2y3fcghcanafkvqr2vv4hwk
```

On five other hosts I tested, it's the same hash we both get:
```
$ nix-prefetch-url https://dl.grafana.com/oss/release/grafana-7.3.4.linux-amd64.tar.gz
[51.5 MiB DL]
path is '/nix/store/gbrhas64dm6xzj95hhhay6g1mp3xhp5q-grafana-7.3.4.linux-amd64.tar.gz'
0icwxikan1bmvj0a708g34lky6cvl0mvmcgx3ihc9fpj2qgxlrgv
```
