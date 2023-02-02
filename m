From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tarball job: more --show-trace
Date: Thu, 02 Feb 2023 18:20:58 +0000
Message-ID: <214233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214233
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into a really useless log here:
https://hydra.nixos.org/log/487b2k81x1nkhgi13b8z1xdw4ibj97iv-nixos-channel-23.05pre450719.c11c55dd08a.drv
Now we'd get a full trace instead, pointing to the bad package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214233
base-commit: f90a34bbc984e1d4d21173fd9c76077f4b7b8fc7
