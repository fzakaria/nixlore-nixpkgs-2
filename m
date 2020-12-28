From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: add currently compiling package dirs to load-path
Date: Mon, 28 Dec 2020 04:15:14 +0000
Message-ID: <107777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107777
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See item 1 in https://github.com/nix-community/emacs-overlay/issues/74#issuecomment-751131321. The "emacsHookDone=1" part is admittedly very hacky, suggestions are appreciated. (Edit: No longer hacky, see below)

###### Things done

- Built on platform(s)
   - [x] NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107777
base-commit: 56923181e9535fe2c142d16ba1ee717762abdb53
