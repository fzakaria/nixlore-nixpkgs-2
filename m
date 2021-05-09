From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: fix a functionality regression in 1.9.0
Date: Sun, 09 May 2021 00:14:49 +0000
Message-ID: <122261.c835587032@nixpkgs.nixlore.dev>
In-Reply-To: <122261@nixpkgs.nixlore.dev>
References: <122261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122261#issuecomment-835587032
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122261` at 52b71830 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- herwig
- python39Packages.rivet
- sherpa

  9 packages built successfully:

- fastnlo_toolkit
- professor
- python38Packages.fastnlo_toolkit
- rivet (python38Packages.rivet)
- yoda (python38Packages.yoda)
- python39Packages.fastnlo_toolkit
- python39Packages.yoda
- thepeg
- yoda-with-root

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/yoda/default.nix:56:5:
```
   |
56 |     license     = lib.licenses.gpl3;
   |     ^
```
