From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord Canary 0.0.143 fails to build with `withOpenASAR = true;`
Date: Thu, 10 Nov 2022 17:31:22 +0000
Message-ID: <200561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200561
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `(discord-canary.override {withOpenASAR = true;})`

### Build log
https://gist.github.com/fufexan/0cfa71fa45e51578381a03161a9cecc3

### Additional context
It is working fine either without OpenASAR or with OpenASAR on 0.0.142.

### Notify maintainers

@MP2E @devins2518 @Artturin @Infinidoge

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.11 (Raccoon), 22.11.20221030.412b991`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/nix/flake-channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200561
