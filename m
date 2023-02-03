From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] make-squashfs,make-iso9660-image: use `__structuredAttrs`
Date: Fri, 03 Feb 2023 14:30:54 +0000
Message-ID: <214373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214373
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to enable [discarding of references](https://github.com/NixOS/nix/pull/7087), an upcoming feature of Nix which requires structured attrs.

This also makes the builder for make-iso9660-image more robust since we can pass proper arrays instead of space-separated strings.

For reference, `__structuredAttrs` is supported since Nix 2.0 and nixpkgs https://github.com/NixOS/nixpkgs/pull/175649.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214373
base-commit: ffd4978ea9236687d0bf74c3758810eb7d592572
