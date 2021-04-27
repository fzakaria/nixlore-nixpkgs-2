From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-limit: 0.0.8, shellhub-agent: 0.6.4
Date: Tue, 27 Apr 2021 23:32:32 +0000
Message-ID: <120950.c828022601@nixpkgs.nixlore.dev>
In-Reply-To: <120950@nixpkgs.nixlore.dev>
References: <120950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120950#issuecomment-828022601
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120950` at cf87cf53 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cargo-limit
- shellhub-agent

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/shellhub-agent/default.nix:21:15:
```
   |
21 |   patches = [ ./fix-go-mod-deps.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 120950` at cf87cf53 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cargo-limit
- shellhub-agent

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/shellhub-agent/default.nix:21:15:
```
   |
21 |   patches = [ ./fix-go-mod-deps.patch ];
   |               ^
```
