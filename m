From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb: 4.2.2 -> 4.3.0
Date: Tue, 09 Mar 2021 01:58:14 +0000
Message-ID: <115469.c793262101@nixpkgs.nixlore.dev>
In-Reply-To: <115469@nixpkgs.nixlore.dev>
References: <115469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115469#issuecomment-793262101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115469` at 02b64e91 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pcb <https://gist.github.com/e671f936419d012a9156372bab5e99fc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/pcb/default.nix:63:5:
```
   |
63 |     license = licenses.gpl2;
   |     ^
```
