From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 20.06.6 -> 21.02.0
Date: Wed, 10 Mar 2021 04:11:59 +0000
Message-ID: <115685.c794843632@nixpkgs.nixlore.dev>
In-Reply-To: <115685@nixpkgs.nixlore.dev>
References: <115685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115685#issuecomment-794843632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115685` at 6dc1177c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wxmaxima <https://gist.github.com/5e29990d9f350fac298331a64c1954e5>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/wxmaxima/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
