From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight: 4.5 -> 4.6
Date: Tue, 20 Jul 2021 00:39:56 +0000
Message-ID: <130677.c882957298@nixpkgs.nixlore.dev>
In-Reply-To: <130677@nixpkgs.nixlore.dev>
References: <130677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130677#issuecomment-882957298
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130677` at 85ced22d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- clight

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clight/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130677` at 85ced22d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- clight
