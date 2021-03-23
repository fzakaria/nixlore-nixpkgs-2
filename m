From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.52.2 -> 3.53.0
Date: Tue, 23 Mar 2021 04:58:41 +0000
Message-ID: <117317.c804617402@nixpkgs.nixlore.dev>
In-Reply-To: <117317@nixpkgs.nixlore.dev>
References: <117317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117317#issuecomment-804617402
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117317` at dd9f1912 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- filezilla

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/ftp/filezilla/default.nix:66:5:
```
   |
66 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 117317` at dd9f1912 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- filezilla

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/ftp/filezilla/default.nix:66:5:
```
   |
66 |     license = licenses.gpl2;
   |     ^
```
