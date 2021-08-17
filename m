From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tome4: 1.6.7 -> 1.7.4
Date: Tue, 17 Aug 2021 16:11:52 +0000
Message-ID: <134223.c900433771@nixpkgs.nixlore.dev>
In-Reply-To: <134223@nixpkgs.nixlore.dev>
References: <134223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134223#issuecomment-900433771
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134223` at 796872c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tome4

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/tome4/default.nix:73:5:
```
   |
73 |     license = licenses.gpl3;
   |     ^
```
