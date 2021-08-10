From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginac: 1.8.0 -> 1.8.1
Date: Tue, 10 Aug 2021 10:41:31 +0000
Message-ID: <133322.c895923283@nixpkgs.nixlore.dev>
In-Reply-To: <133322@nixpkgs.nixlore.dev>
References: <133322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133322#issuecomment-895923283
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133322` at e36200fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ginac

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/ginac/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
