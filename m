From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 1.17.2 -> 1.20.0
Date: Tue, 16 Feb 2021 09:13:49 +0000
Message-ID: <113278.c779695951@nixpkgs.nixlore.dev>
In-Reply-To: <113278@nixpkgs.nixlore.dev>
References: <113278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113278#issuecomment-779695951
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113278` at e180ed23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- skaffold <https://gist.github.com/9dc411498630ba5f751455f1bfbf4f37>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/skaffold/default.nix:18:3:
```
   |
18 |   buildFlagsArray = let t = "github.com/GoogleContainerTools/skaffold/pkg/skaffold"; in  ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113278` at e180ed23 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- skaffold <https://gist.github.com/36759e1ee84697e8a7eb5299786b987b>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/skaffold/default.nix:18:3:
```
   |
18 |   buildFlagsArray = let t = "github.com/GoogleContainerTools/skaffold/pkg/skaffold"; in  ''
   |   ^
```
