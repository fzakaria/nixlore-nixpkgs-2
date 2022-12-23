From: "markpash" <markpash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Fri, 23 Dec 2022 16:58:53 +0000
Message-ID: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435
X-GitHub-Login: markpash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to statically build a rust package, it needs to compile `rustc` first and doesn't get it from the cache.

### Steps To Reproduce
`nix build nixpkgs#pkgsStatic.bandwhich`

### Expected behavior
It would be expected to fetch the `rustc` from the cache, and use that to build the rust-based package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207435
