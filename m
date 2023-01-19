From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/make-options-doc: use dummy store for XML conversion
Date: Thu, 19 Jan 2023 20:48:18 +0000
Message-ID: <211648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211648
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirror of https://gitlab.com/rycee/nmd/-/merge_requests/10

`dummy://` was added in Nix 2.4, but since we use `pkgs.nix` directly this is not an issue. https://nixos.org/manual/nix/unstable/release-notes/rl-2.4.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211648
base-commit: 7543754ef892785e01eeb609b7ec1051a1bcfbe8
