From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Mon, 14 Nov 2022 22:58:38 +0000
Message-ID: <200033.c1314515899@nixpkgs.nixlore.dev>
In-Reply-To: <200033@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#issuecomment-1314515899
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`envoy` fails for me on aarch64-linux

```
error: hash mismatch in fixed-output derivation '/nix/store/4x5zgyw71nbph204nzxj2fab1c7j53g4-envoy-1.23.1-deps.tar.gz.drv':
         specified: sha256-/L/QC1nOLqLUGoXfNSXYqA+QHJ8euLLXPvfNEpTGBBc=
            got:    sha256-AkNQ5+HVliSQAB5hmrW1eADKfW/GQhxZZPo3S+eISdo=
```
