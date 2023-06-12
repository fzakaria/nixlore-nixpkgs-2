From: "nemobis" <nemobis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nonfree package "infra" (Elastic License)
Date: Mon, 12 Jun 2023 15:43:23 +0000
Message-ID: <237376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237376
X-GitHub-Login: nemobis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The "infra" package is nonfree.

### Steps To Reproduce
Steps to reproduce the behavior:
1. https://github.com/NixOS/nixpkgs/blob/release-23.05/pkgs/tools/admin/infra/default.nix
2. https://github.com/infrahq/infra/blob/v0.21.0/LICENSE

### Expected behavior
The package should only contain free software.

### Additional context

The "infrahq/infra" repository uses the infamous nonfree license "Elastic License" since [April 2022](https://github.com/infrahq/infra/commit/676b37ca2f2712c51508a5369bfe16f436297f56). The nixpkg incorrectly states that it's under MIT license. The package needs to be removed, reverted to the [last known free version](https://github.com/infrahq/infra/releases/tag/v0.10.0) or manually cleansed from nonfree code (via a fork?).

### Notify maintainers

@peterromfeldhk @pdevine

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237376
