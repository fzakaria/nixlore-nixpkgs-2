From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs upstream uses openssl 3
Date: Mon, 27 Jun 2022 14:57:05 +0000
Message-ID: <179346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179346
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Our build of nodejs 18 uses OpenSSL v1, but upstream uses v3.

Actually, that suits me because it doesn't break webpack 4 like it does with upstream, but it also feels wrong so I thought I'd report it :-)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `node -e 'console.log(process.versions.openssl)'`

### Expected behavior
return openssl v3

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.20220617.d17a56d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(wmertens): `"nix-ld"`
 - channels(root): `"nixos-21.11beta333771.8e6b3914626, nixos-hardware"`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179346
