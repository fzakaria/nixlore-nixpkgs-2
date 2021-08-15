From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftrace: 0.9.4 -> 0.10
Date: Sun, 15 Aug 2021 02:47:13 +0000
Message-ID: <134059.c898986791@nixpkgs.nixlore.dev>
In-Reply-To: <134059@nixpkgs.nixlore.dev>
References: <134059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134059#issuecomment-898986791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134059` at 1c244c9d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- uftrace

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/uftrace/default.nix:21:5:
```
   |
21 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 134059` at 1c244c9d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- uftrace

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/uftrace/default.nix:21:5:
```
   |
21 |     license = lib.licenses.gpl2;
   |     ^
```
