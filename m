From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flutter vendorHashes are nondeterministic
Date: Thu, 19 Jan 2023 16:46:19 +0000
Message-ID: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages built with Flutter work at first, but drift away from the original `vendorHash` at some point. The cause of this issue has not been determined yet, but it increases maintenance burden and makes packages suddenly red, even without changes and therefore is of utmost importance.


**FluffyChat**, for example, **randomly broke** between 2022-08-11 and 2022-08-15, despite there being **no commits modifying it**: see https://hydra.nixos.org/build/205552823 and https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/networking/instant-messengers/fluffychat/default.nix


Some investigation already happened on https://github.com/NixOS/nixpkgs/pull/210287 by @NickCao.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211606
