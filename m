From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psi-plus: 1.4.1473 -> 1.5.1520
Date: Mon, 10 May 2021 14:01:18 +0000
Message-ID: <122448.c836738699@nixpkgs.nixlore.dev>
In-Reply-To: <122448@nixpkgs.nixlore.dev>
References: <122448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122448#issuecomment-836738699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122448` at e4022f02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- psi-plus
- usrsctp

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/psi-plus/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 122448` at e4022f02 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- psi-plus
- usrsctp
