From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitwarden using outdated NodeJS-16
Date: Mon, 22 May 2023 17:15:08 +0000
Message-ID: <233460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233460
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nodejs-16 has been marked insecure and EOL, however, `bitwarden` is still depending on it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `bitwarden`
2. Get error message about `nodejs` being marked insecure and has been EOL'ed. Unfortunately, I cannot reproduce the error message due to nix flake caching(?), the error message only appears the first time the error is encountered.

### Expected behavior
`bitwarden` successfully installs.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@amarshall
@Kiwi

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 23.05 (Stoat), 23.05.20230521.50a1831`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixos"`
 - channels(bill): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233460
