From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.4.10 -> 2.4.11
Date: Sat, 10 Apr 2021 17:59:35 +0000
Message-ID: <119064.c817179308@nixpkgs.nixlore.dev>
In-Reply-To: <119064@nixpkgs.nixlore.dev>
References: <119064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119064#issuecomment-817179308
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119064` at f820b788 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- onedrive

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sync/onedrive/default.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
