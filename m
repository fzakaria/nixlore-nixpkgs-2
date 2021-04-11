From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdirstat: 1.7 -> 1.7.1
Date: Sun, 11 Apr 2021 17:04:12 +0000
Message-ID: <119143.c817339263@nixpkgs.nixlore.dev>
In-Reply-To: <119143@nixpkgs.nixlore.dev>
References: <119143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119143#issuecomment-817339263
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119143` at 48629237 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qdirstat

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/qdirstat/default.nix:53:5:
```
   |
53 |     license = licenses.gpl2;
   |     ^
```
