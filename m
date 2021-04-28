From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bslizr: 1.2.12 -> 1.2.14
Date: Wed, 28 Apr 2021 05:44:22 +0000
Message-ID: <120977.c828161229@nixpkgs.nixlore.dev>
In-Reply-To: <120977@nixpkgs.nixlore.dev>
References: <120977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120977#issuecomment-828161229
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120977` at 5ced2db1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bslizr

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bslizr/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
