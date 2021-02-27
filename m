From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 0.3.0 -> 0.4.0
Date: Sat, 27 Feb 2021 00:07:29 +0000
Message-ID: <114520.c786959288@nixpkgs.nixlore.dev>
In-Reply-To: <114520@nixpkgs.nixlore.dev>
References: <114520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114520#issuecomment-786959288
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114520` at b8f9a306 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- alass <https://gist.github.com/2f5e298b24977161d598182b1364fdaa>
- sub-batch <https://gist.github.com/8b6052db3e0671ed58590fb2e68a8d7e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/alass/default.nix:30:5:
```
   |
30 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114520` at b8f9a306 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- alass <https://gist.github.com/d3166f9d42cb6634ac73b00591b0c7d0>
- sub-batch <https://gist.github.com/cff7c4f98ef29aa319df08775864c893>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/alass/default.nix:30:5:
```
   |
30 |     license = licenses.gpl3;
   |     ^
```
