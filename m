From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bettercap: 2.30.2 -> 2.31.0
Date: Thu, 22 Apr 2021 06:52:11 +0000
Message-ID: <120150.c824588196@nixpkgs.nixlore.dev>
In-Reply-To: <120150@nixpkgs.nixlore.dev>
References: <120150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120150#issuecomment-824588196
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120150` at 6d918cad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bettercap

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/bettercap/default.nix:36:5:
```
   |
36 |     license = with licenses; gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 120150` at 6d918cad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bettercap
