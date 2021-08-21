From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibclean: 3.04 -> 3.06
Date: Sat, 21 Aug 2021 22:52:55 +0000
Message-ID: <134968.c903185540@nixpkgs.nixlore.dev>
In-Reply-To: <134968@nixpkgs.nixlore.dev>
References: <134968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134968#issuecomment-903185540
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134968` at ed826700 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bibclean

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/typesetting/bibclean/default.nix:23:5:
```
   |
23 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 134968` at ed826700 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bibclean

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/typesetting/bibclean/default.nix:23:5:
```
   |
23 |     license = licenses.gpl2;
   |     ^
```
