From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyzer installed by rustup not in path
Date: Sat, 03 Dec 2022 00:39:22 +0000
Message-ID: <204208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204208
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

rustup distributes the `rust-analyzer` binary, which can be installed with `rustup component add rust-analyzer`.

Unlike the other binaries that are managed by rustup (`rustc`, `cargo`) the `rust-analyzer` binary will not have a wrapper that forwards to the installed binary, which is located at paths like: `~/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rust-analyzer`

This needs to be added to the path manually for editors that use RA to work properly.

### Expected behavior

rust-analyzer is in the path after running `rustup component add rust-analyzer`.

### Notify maintainers

@Mic92 

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204208
