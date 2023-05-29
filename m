From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gst-plugins-rs
Date: Mon, 29 May 2023 03:32:55 +0000
Message-ID: <234723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234723
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build and test *gst-plugins-rs* on Hydra

### Build log

https://hydra.nixos.org/build/220925319/log

### Additional context

Tests time out when building gst-plugins-rs on Hydra.
This was reported to occur on Darwin in #225143, but also occurs on Linux as well. Currently, there is no up-to-date build for aarch64-linux in cache.nixos.org.

- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gst_all_1.gst-plugins-rs.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gst_all_1.gst-plugins-rs.aarch64-linux

See intermittent Hydra failures

### Notify maintainers

@lilyinstarlight

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234723
