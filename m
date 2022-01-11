From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Tue, 11 Jan 2022 17:23:55 +0000
Message-ID: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a WIP on integrating [Knot Resolver 6.x](https://www.knot-resolver.cz/documentation/latest/upgrading-to-6.html) into NixOS.  It brings huge changes, mainly to configuration.

_If you're interested, let me know here or in another way.  I can refresh this PR, etc._
- Upstream Knot Resolver 6.x uses configuration model that is YAML/JSON-based.
- In NixOS it's natural to supply nix-written `settings` attr-tree, as it naturally converts to JSON, which is a subset of YAML.
- The (future) upstream tool is used to thoroughly type-check the config in advance (during `nixos-rebuild`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154610
base-commit: bee32b14612d6a73ccbb654ef4edf844124c7396
