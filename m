From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "fetching arbitrary (maybe dangling) commits may be a security risk"
Date: Tue, 21 Jun 2022 07:34:17 +0000
Message-ID: <178410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178410
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/f0db300ceb72f40dd48e0687f985dfd9040ad9f7/pkgs/build-support/fetchgit/default.nix#L35

Can anybody provide a pointer on why allowing dangling commits to be fetched is a security risk?  I can't seem to find any details on this.  Is the risk because people assume "unreachable" means "deleted"?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178410
