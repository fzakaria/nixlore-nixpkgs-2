From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20210209 -> 20210328
Date: Mon, 24 May 2021 20:02:44 +0000
Message-ID: <124290.c847299342@nixpkgs.nixlore.dev>
In-Reply-To: <124290@nixpkgs.nixlore.dev>
References: <124290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124290#issuecomment-847299342
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124290` at 9cf6b9d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- btrbk
- mbuffer
- sanoid

--------

Result of `nixpkgs-review pr 124290` at 9cf6b9d6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- btrbk
- mbuffer
- sanoid

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/mbuffer/default.nix:28:5:
```
   |
28 |     license = lib.licenses.gpl3;
   |     ^
```
