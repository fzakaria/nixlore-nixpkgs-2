From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] postsrsd: 1.10 -> 1.11
Date: Tue, 17 Aug 2021 02:39:28 +0000
Message-ID: <134222.c899949108@nixpkgs.nixlore.dev>
In-Reply-To: <134222@nixpkgs.nixlore.dev>
References: <134222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134222#issuecomment-899949108
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134222` at a4992858 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postsrsd

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/mail/postsrsd/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 134222` at a4992858 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postsrsd

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/mail/postsrsd/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
