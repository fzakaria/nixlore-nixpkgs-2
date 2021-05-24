From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 3.1.1 -> 3.1.2
Date: Mon, 24 May 2021 09:53:47 +0000
Message-ID: <124241.c846927446@nixpkgs.nixlore.dev>
In-Reply-To: <124241@nixpkgs.nixlore.dev>
References: <124241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124241#issuecomment-846927446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124241` at 1071aeb2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.postgis (postgresql11Packages.postgis)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/postgresql/ext/postgis.nix:75:5:
```
   |
75 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 124241` at 1071aeb2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.postgis (postgresql11Packages.postgis)
