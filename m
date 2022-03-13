From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pantheon: enable xdg desktop integration
Date: Sun, 13 Mar 2022 04:55:29 +0000
Message-ID: <163960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163960
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This prevents the embarrassing situation in https://github.com/NixOS/nixpkgs/pull/163828 from happening again.

Maybe, we didn't see such issue on those patched apps previously due to https://github.com/elementary/granite/commit/f88712258f982c5507e371779ff331fa07b12429#diff-9c051dce9be6e885ed087c778e6fdd6ddc239ef72313eb6846004d4fc72ea503R115, but :-(

###### Things done

- [x] Cherry-picked to 6c85fd053052d9c3073973d127cf22c7b1a8797f and test locally with `nix run github:bobby285271/test-pantheon --override-input nixpkgs 'git+file:///home/bobby285271/nixpkgs?ref=gnome-42-fixup'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163960
base-commit: 05fa1079a08a7d8745c4db963f126be3dc8fa353
