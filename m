From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test nixos-install-tools package
Date: Wed, 19 May 2021 15:42:12 +0000
Message-ID: <123696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123696
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

https://github.com/NixOS/nixpkgs/pull/122784 provides the option to install NixOS from a mere Nix system via nix-shell.

Although it seems to be only a small deviation from the usual installation procedure, it'd be beneficial to test this installation method nonetheless. Ideally we'd test this using a non-NixOS VM image. If I understand correctly, this means that we can't reuse the existing installer tests or much of the NixOS VM testing infrastructure for that matter.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123696
