From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Post 20.09 cleanup
Date: Tue, 27 Oct 2020 17:57:59 +0000
Message-ID: <101863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101863
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Add metadata around kernel "flavors" (e.g. zen, xen, hardened) to allow for easier conditional `meta.broken` cc @NeQuissimus 
  - [x] backport changes, and then mark appropriate linux modules as broken
- [ ] go through the failing nixosTests, mark failing tests as broken
- [x] "forward port" some of the python breakages. https://github.com/NixOS/nixpkgs/commit/87b50c25ba9f67c918353226fb202a75ea090e59

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101863
