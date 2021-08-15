From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfdashboard: 0.9.2 -> 0.9.3
Date: Sun, 15 Aug 2021 06:25:30 +0000
Message-ID: <133879.c899002961@nixpkgs.nixlore.dev>
In-Reply-To: <133879@nixpkgs.nixlore.dev>
References: <133879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133879#issuecomment-899002961
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133879` at f70908a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.xfdashboard

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:366:7:
```
    |
366 |       value = f name (catAttrs name sets);
    |       ^
```
