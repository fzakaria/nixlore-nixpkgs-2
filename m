From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: 4.13 -> 4.14
Date: Tue, 09 Mar 2021 21:46:27 +0000
Message-ID: <115616.c794499274@nixpkgs.nixlore.dev>
In-Reply-To: <115616@nixpkgs.nixlore.dev>
References: <115616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115616#issuecomment-794499274
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115616` at 0e05c295 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- squid <https://gist.github.com/107880d5698628f68582ca1edc99f61b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/squid/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
