From: "roidelapluie" <roidelapluie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prometheus: 2.30.3 -> 2.35.0
Date: Thu, 21 Apr 2022 12:47:24 +0000
Message-ID: <168706.c1105165508@nixpkgs.nixlore.dev>
In-Reply-To: <168706@nixpkgs.nixlore.dev>
References: <168706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168706#issuecomment-1105165508
X-GitHub-Login: roidelapluie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build  .#prometheus
error: builder for '/nix/store/vd3zil9bbd6zlj51ahzpkbgsfcibw2pf-prometheus-2.35.0-go-modules.drv' failed with exit code 1;
       last 6 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/lqbah4qvswff5vc065lrcidss9k358jm-source
       > source root is source
       > patching sources
       > configuring
       > building
       For full logs, run 'nix log /nix/store/vd3zil9bbd6zlj51ahzpkbgsfcibw2pf-prometheus-2.35.0-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/w3gf9pvlsixfva4nrg588l8c5kfv3ssf-prometheus-2.35.0.drv' failed to build
```

(I don't know why this does not work)
