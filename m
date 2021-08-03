From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergoscf: init at 3.8
Date: Tue, 03 Aug 2021 22:16:15 +0000
Message-ID: <132554.c892202591@nixpkgs.nixlore.dev>
In-Reply-To: <132554@nixpkgs.nixlore.dev>
References: <132554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132554#issuecomment-892202591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132554` at ca3b14fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ergoscf

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/science/chemistry/ergoscf/default.nix:35:16:
```
   |
35 |     homepage = http://http://www.ergoscf.org;
   |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/chemistry/ergoscf/default.nix:14:15:
```
   |
14 |   patches = [ ./math-constants.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 132554` at 7d3b2025 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ergoscf
