From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper: replace `ln -s $libgcc/lib/libgcc_s.so $lib/lib/` with `-L${gccForLibs.libgcc}/lib"`
Date: Thu, 16 Mar 2023 19:02:52 +0000
Message-ID: <221525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested by @trofi:

- https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130614895
- https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130635982

I will do this after #209870 merges.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221525
