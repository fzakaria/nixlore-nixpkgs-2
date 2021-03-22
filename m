From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postsrsd: 1.10 -> 1.11
Date: Mon, 22 Mar 2021 16:17:41 +0000
Message-ID: <117235.c804199174@nixpkgs.nixlore.dev>
In-Reply-To: <117235@nixpkgs.nixlore.dev>
References: <117235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117235#issuecomment-804199174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117235` at 6c81f568 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 117235` at 6c81f568 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
