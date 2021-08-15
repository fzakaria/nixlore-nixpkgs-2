From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 21.02.0 -> 21.05.2
Date: Sun, 15 Aug 2021 10:17:11 +0000
Message-ID: <133998.c899027830@nixpkgs.nixlore.dev>
In-Reply-To: <133998@nixpkgs.nixlore.dev>
References: <133998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133998#issuecomment-899027830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133998` at 0ba50b68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wxmaxima

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/wxmaxima/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 133998` at 0ba50b68 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wxmaxima
