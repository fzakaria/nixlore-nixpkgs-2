From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.make: 2.8.0 -> 2.9.0
Date: Fri, 07 May 2021 17:24:37 +0000
Message-ID: <122045.c834637776@nixpkgs.nixlore.dev>
In-Reply-To: <122045@nixpkgs.nixlore.dev>
References: <122045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122045#issuecomment-834637776
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122045` at 15261016 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openvpn-auth-ldap <https://gist.github.com/af7826d91339ed52076536223c8ace93>

  13 packages built successfully:

- bookworm
- gnustep.back
- gnustep.base
- gnustep.gorm
- gnustep.gui
- gnustep.gworkspace
- gnustep.make
- gnustep.projectcenter
- gnustep.system_preferences
- pikopixel
- sogo
- sope
- unar

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnustep/make/default.nix:30:15:
```
   |
30 |   patches = [ ./fixup-paths.patch ];
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 122045` at 15261016 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openvpn-auth-ldap <https://gist.github.com/039b3b1220a0885d4bb995c641ff5d3e>

  13 packages built successfully:

- bookworm
- gnustep.back
- gnustep.base
- gnustep.gorm
- gnustep.gui
- gnustep.gworkspace
- gnustep.make
- gnustep.projectcenter
- gnustep.system_preferences
- pikopixel
- sogo
- sope
- unar

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnustep/make/default.nix:30:15:
```
   |
30 |   patches = [ ./fixup-paths.patch ];
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
