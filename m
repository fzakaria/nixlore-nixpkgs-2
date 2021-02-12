From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: 33 -> 34
Date: Fri, 12 Feb 2021 23:00:58 +0000
Message-ID: <112945.c778502404@nixpkgs.nixlore.dev>
In-Reply-To: <112945@nixpkgs.nixlore.dev>
References: <112945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112945#issuecomment-778502404
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112945` at edba482e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- ngspice <https://gist.github.com/0f136af6fcd3efe81068583f6ffd5040>
- qucs-s <https://gist.github.com/43059e5725bc65c9877819f324040de6>
- xcircuit <https://gist.github.com/9924301f7539caecd35e0671b73ffaa9>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/ngspice/default.nix:32:5:
```
   |
32 |     license = with licenses; [ "BSD" gpl2 ];
   |     ^
```
