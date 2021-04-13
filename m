From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsearpc: build python3 package
Date: Tue, 13 Apr 2021 22:05:34 +0000
Message-ID: <119366.c819083765@nixpkgs.nixlore.dev>
In-Reply-To: <119366@nixpkgs.nixlore.dev>
References: <119366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119366#issuecomment-819083765
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119366` at 0adaf8e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libsearpc
- seafile-client
- seafile-shared

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libsearpc/default.nix:22:5:
```
   |
22 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 119366` at 0adaf8e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libsearpc
- seafile-client
- seafile-shared
