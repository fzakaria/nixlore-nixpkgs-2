From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 11:04:53 +0000
Message-ID: <96534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b9ac86e7520adee0f9d18a700f8838fca9fe637a.

Added in #92140 for docker which already has this:

https://github.com/NixOS/nixpkgs/blob/22c23f4371843b51289786dae6af0628de4e0276/pkgs/applications/virtualization/docker/default.nix#L182-L186

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96534
base-commit: 9f52537716bd9a8251cf14efc2ff296ca1cd276a
