From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk: broken on i686
Date: Tue, 04 Jan 2022 23:42:20 +0000
Message-ID: <153528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153528
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I think it should be marked as broken to avoid frustrating other people. This package is impossible to build without more than 4G address space due to linker memory exhaustion. It can be built only on 64-bit hosts (the same as Firefox).

And that permanently breaks Gnome 3 on i686. It was possible to build it in the past using local modifications, though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153528
