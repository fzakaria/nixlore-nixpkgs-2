From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.x86_64-darwin fails on staging-next
Date: Mon, 08 Feb 2021 18:00:03 +0000
Message-ID: <112417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stdenv.x86_64-darwin` build is failing on staging-next (#112095) and I don't know what could cause this.

The earliest hydra job this failed on is https://hydra.nixos.org/build/136505930.

The log since then always looks like this:
```
output '/nix/store/hd0fxaykxgp3a8bc3ia17n18zsb06fbd-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/2q831bygr0ddkjk4bgix42ym9ha1jpmm-bootstrap-stage0-clang
  /nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools
```

Pinging people that touched the darwin stdenv in recent times:
@thefloweringash @holymonson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112417
