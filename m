From: "ajmasia" <ajmasia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insync-v3 server doesn't seem to start
Date: Sun, 26 Dec 2021 00:41:36 +0000
Message-ID: <152161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152161
X-GitHub-Login: ajmasia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've installed insync-v3 and when run `insync start && insync show`, I get this message `Insync doesn't seem to be running. Start it first`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `insync start`
2. `insync show`

My sytem config:

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(ajmasia): `"nixpkgs-unstable-22.05pre339357.3e4c1337b93"`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
### Notify maintainers
@siraben @benley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152161
