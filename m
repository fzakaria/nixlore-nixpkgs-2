From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.3.3 -> 7.3.4
Date: Wed, 25 Nov 2020 18:03:58 +0000
Message-ID: <104794.c733864820@nixpkgs.nixlore.dev>
In-Reply-To: <104794@nixpkgs.nixlore.dev>
References: <104794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104794#issuecomment-733864820
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I also get the `1fm...` hash:

```
vin@scadrial ~> nix-prefetch-url https://dl.grafana.com/oss/release/grafana-7.3.4.linux-amd64.tar.gz
path is '/nix/store/sg9dnqkz9xlkx99ciw8ax5m09sgwkv2h-grafana-7.3.4.linux-amd64.tar.gz'
1fmfscfbdg2wdzf5fbad83pln4azy2y3fcghcanafkvqr2vv4hwk
```

That's pretty annoying, but I'm not sure what can be done...
