From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chore: Use python with dbus in pidgin
Date: Tue, 23 Mar 2021 22:28:43 +0000
Message-ID: <117408.c805309043@nixpkgs.nixlore.dev>
In-Reply-To: <117408@nixpkgs.nixlore.dev>
References: <117408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117408#issuecomment-805309043
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117408` at b4946f56 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built successfully:

- pidgin
- pidgin-carbons
- pidgin-latex
- pidgin-mra
- pidgin-msn-pecan
- pidgin-opensteamworks
- pidgin-osd
- pidgin-otr
- pidgin-sipe
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- purple-discord
- purple-facebook
- purple-hangouts
- purple-lurch
- purple-matrix
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- skype4pidgin
- telegram-purple
- telepathy-haze
- toxprpl

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:32:3:
```
   |
32 |   buildInputs = let
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:54:15:
```
   |
54 |   patches = [ ./pidgin-makefile.patch ./add-search-path.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:54:39:
```
   |
54 |   patches = [ ./pidgin-makefile.patch ./add-search-path.patch ];
   |                                       ^
```
--------

Result of `nixpkgs-review pr 117408` at b4946f56 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built successfully:

- pidgin
- pidgin-carbons
- pidgin-latex
- pidgin-mra
- pidgin-msn-pecan
- pidgin-opensteamworks
- pidgin-osd
- pidgin-otr
- pidgin-sipe
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- purple-discord
- purple-facebook
- purple-hangouts
- purple-lurch
- purple-matrix
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- skype4pidgin
- telegram-purple
- telepathy-haze
- toxprpl

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:32:3:
```
   |
32 |   buildInputs = let
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:54:15:
```
   |
54 |   patches = [ ./pidgin-makefile.patch ./add-search-path.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:54:39:
```
   |
54 |   patches = [ ./pidgin-makefile.patch ./add-search-path.patch ];
   |                                       ^
```
