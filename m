From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Sun, 11 Jul 2021 20:50:08 +0000
Message-ID: <129962.c877859368@nixpkgs.nixlore.dev>
In-Reply-To: <129962@nixpkgs.nixlore.dev>
References: <129962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962#issuecomment-877859368
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129962` at 96a1131d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages built successfully:

- libgnt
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
- purple-mm-sms
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- skype4pidgin
- telegram-purple
- telepathy-haze
- toxprpl

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:54:15:
```
   |
54 |   patches = [ ./pidgin-makefile.patch ./add-search-path.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libgnt/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:31:3:
```
   |
31 |   buildInputs = let
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/pidgin/default.nix:54:39:
```
   |
54 |   patches = [ ./pidgin-makefile.patch ./add-search-path.patch ];
   |                                       ^
```
--------

Result of `nixpkgs-review pr 129962` at 96a1131d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages built successfully:

- libgnt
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
- purple-mm-sms
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- skype4pidgin
- telegram-purple
- telepathy-haze
- toxprpl
