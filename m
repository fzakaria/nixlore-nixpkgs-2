From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.influxdb: enable tests
Date: Sat, 27 Feb 2021 10:43:31 +0000
Message-ID: <114548.c787052521@nixpkgs.nixlore.dev>
In-Reply-To: <114548@nixpkgs.nixlore.dev>
References: <114548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114548#issuecomment-787052521
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114548` at 1d096ad3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.influxdb <https://gist.github.com/9905f23003729cb90e5ad0b1790be111>
- python37Packages.influxgraph <https://gist.github.com/c0f02ca4a4292c3ffd0e1bac2ade5da1>
- python38Packages.influxdb <https://gist.github.com/f2d08683a9c155cdf3c5f8f24c0ab0f6>
- python38Packages.influxgraph <https://gist.github.com/819f7651ddee17b10380ff9e155f4c9f>
- python39Packages.influxdb <https://gist.github.com/7bd272ebc1f73a16dac6a48a893d2c93>
- python39Packages.influxgraph <https://gist.github.com/fa52c33f5a5c07c8a42c92c7607a311a>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/influxdb/default.nix:45:5:
```
   |
45 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 114548` at 1d096ad3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python37Packages.influxdb <https://gist.github.com/a53ddf12f4920cf09b6dea6605950115>
- python37Packages.influxgraph <https://gist.github.com/2ccc226d122055ad58d038942fce6b00>
- python38Packages.influxdb <https://gist.github.com/6b8eb06b5cfb4d90f9307d8277bef0c5>
- python38Packages.influxgraph <https://gist.github.com/e21b797c02ae1adec791ec09e53c6fca>
- python39Packages.influxdb <https://gist.github.com/480e5b8e2522ac6ab7193e8502cbcea4>
- python39Packages.influxgraph <https://gist.github.com/0df0441fc59fc1805dea8d32ecb87826>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/influxdb/default.nix:45:5:
```
   |
45 |     (fetchpatch {
   |     ^
```
