From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshpass: 1.06 -> 1.09
Date: Tue, 09 Mar 2021 17:53:20 +0000
Message-ID: <115560.c794231003@nixpkgs.nixlore.dev>
In-Reply-To: <115560@nixpkgs.nixlore.dev>
References: <115560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115560#issuecomment-794231003
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115560` at 47d3bb69 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sshpass <https://gist.github.com/ef390cb923bdb00876a1605acc199862>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/sshpass/default.nix:15:5:
```
   |
15 |     license = licenses.gpl2;
   |     ^
```
