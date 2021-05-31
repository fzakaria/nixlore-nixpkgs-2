From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] weechatScripts.wee-slack: 2.7.0 -> 2.8.0
Date: Mon, 31 May 2021 14:36:01 +0000
Message-ID: <125094.c851532217@nixpkgs.nixlore.dev>
In-Reply-To: <125094@nixpkgs.nixlore.dev>
References: <125094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125094#issuecomment-851532217
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125094` at 9bbf2ec1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- weechatScripts.wee-slack

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix:15:5:
```
   |
15 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix:25:5:
```
   |
25 |     ./load_weemoji_path.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
