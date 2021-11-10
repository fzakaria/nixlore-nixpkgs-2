From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fix darwin build of unar
Date: Wed, 10 Nov 2021 14:59:41 +0000
Message-ID: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be interesting to know if this is compatible enough with unrar so we could use it in place of unrar in some packages that nowadays depends on it optionally (like calibre and mcomix).

Sadly `unar` doesn't build on macOS right now, so we can't use this on macOS.

If someone could make `unar` work on macOS, it would be great. I did try to do it here but could get it to fix the link issue: https://github.com/thiagokokada/nixpkgs/commit/2e0db0e7475b3d3af01c06b3d8333566dff74e48

_Originally posted by @thiagokokada in https://github.com/NixOS/nixpkgs/issues/145229#issuecomment-965327235_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145368
