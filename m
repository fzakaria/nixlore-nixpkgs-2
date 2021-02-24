From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.wee-slack: 2.6.0 -> 2.7.0
Date: Wed, 24 Feb 2021 17:21:09 +0000
Message-ID: <114258.c785237774@nixpkgs.nixlore.dev>
In-Reply-To: <114258@nixpkgs.nixlore.dev>
References: <114258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114258#issuecomment-785237774
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114258` at c3ea33e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- weechatScripts.wee-slack <https://gist.github.com/8274557be375e628801246ba6d5430db>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix:15:5:
```
   |
15 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix:22:5:
```
   |
22 |     ./0001-hardcode-json-file-path.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
