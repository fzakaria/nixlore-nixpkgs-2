From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foot: support utmp properly in 1.15.0 / foot NixOS module
Date: Tue, 18 Jul 2023 14:07:08 +0000
Message-ID: <244165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244165
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/2439763 gives us 1.15.0 with somewhat enhanced utmp support. We should add a foot module that can enable libutemper with the appropriate setuid wrapper for `$out/lib/utemper/utemper` and set `-Dutmp-default-helper-path=…`  accordingly in foot's build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244165
