From: "StarLederer" <StarLederer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode is missing code-tunnel binary
Date: Tue, 22 Aug 2023 17:28:50 +0000
Message-ID: <250794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250794
X-GitHub-Login: StarLederer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

VSCode has recently added [new CLI capabilities](https://code.visualstudio.com/docs/editor/command-line#_create-remote-tunnel). The `code tunnel` command is currently broken in VSCode from Nixpkgs (v.1.81.1).

### Steps To Reproduce

Steps to reproduce the behavior:

1. `NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#vscode`
1. `code tunnel -help`
1. See the error

### Expected behavior

`code tunnel -help` is expected to produce the same output as documented [here](https://code.visualstudio.com/docs/editor/command-line#_create-remote-tunnel).

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/55361752/bdca87b5-93f9-44f2-bec8-d8557710b307)

### Notify maintainers

@LudovicoPiero (I used the git method and you were the last author, please let me know who else I should @)

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.11 (Tapir), 23.11.20230820.0b07d49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250794
