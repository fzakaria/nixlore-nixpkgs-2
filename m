From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nym: 0.8.1 -> 0.10.0
Date: Thu, 06 May 2021 17:00:58 +0000
Message-ID: <121932.c833688726@nixpkgs.nixlore.dev>
In-Reply-To: <121932@nixpkgs.nixlore.dev>
References: <121932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121932#issuecomment-833688726
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121932` at 9c6599f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nym

  3 suggestions:

- warning: unused-argument

Unused argument: `libredirect`.
Near pkgs/applications/networking/nym/default.nix:6:3:
```
  |
6 | , libredirect
  |   ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/applications/networking/nym/default.nix:7:3:
```
  |
7 | , writeText
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/nym/default.nix:27:15:
```
   |
27 |   patches = [ ./ignore-networking-tests.patch ];
   |               ^
```
