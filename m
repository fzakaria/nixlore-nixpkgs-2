From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nix: put each version in a separate file
Date: Tue, 17 Jan 2023 02:02:12 +0000
Message-ID: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Some of us need to keep around specific versions of nix.

The recent churn of which Nix versions are or are not in nixpkgs is causing a lot of merge conflicts for us.

Let's put each version in a separate file, so these churn commits aren't constantly conflicting with nearby lines of code.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211172
base-commit: 2628fae01937fdab66b7868cc0d3031aed4c8094
