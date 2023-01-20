From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: remove ninjin as maintainer
Date: Fri, 20 Jan 2023 14:44:21 +0000
Message-ID: <211777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I am very gradually transitioning away from NixOS and as per my usual mantra I should only stand as maintainer if I am not actively using what I maintain. It has been a lot of fun, but I should step down. I am particularly happy to see the Julia packaging in a much much better state than it was back in 2020, when it ignored its test suite and we were serving binaries to end users that did not even pass the official sanity tests.

There is one or more maintainers remaining for all packages apart from om4: OpenBSD’s m4 implementation. I think it would be a mistake to drop it, as it is a POSIX-compliant, small, and sensible m4 implementations to go along with the much more extensive GNU offering. Plus, it is *very* stable and slow-moving code and should thus be a breeze to maintain.

Cc: @7c6f434c, @nickcao, and @wegank who are (were?) my co-maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211777
base-commit: b799bb34ee586386381a384e9de1ce74da97876f
