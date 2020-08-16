From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maintainers: prefix number with underscore
Date: Sun, 16 Aug 2020 03:11:48 +0000
Message-ID: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same pattern that is already used for packages, I think it makes sense to reuse it here.

https://github.com/NixOS/nixpkgs/blob/4789d6feafd9ba0613b9f1fd4dcd6b1ed0572f4b/pkgs/top-level/all-packages.nix#L531-L545

GitHub doesn't allow usernames with underscores so these won't collide with another user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95553
base-commit: c5815280e92112a25d958a2ec8b3704d7d90c506
