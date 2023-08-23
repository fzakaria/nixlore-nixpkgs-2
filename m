From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to export drawio diagram using the CLI
Date: Wed, 23 Aug 2023 14:12:55 +0000
Message-ID: <250986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250986
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It is impossible to export diagrams via the drawio CLI.
When running the export command it ends up with the following message:
`Error: input file/directory not found`

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a drawio diagram
2. run `drawio  -x -f svg -o /tmp/foo.svg ./foo.drawio`

### Expected behavior
A svg file is output. 

### Screenshots
N/A

### Additional context
Installed from stable channel. Running wayland. The graphical version is working correctly

### Notify maintainers
@alyssais @DarkOnion0 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 system: `"x86_64-linux"`
 - host os: `Linux 6.4.8-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230822.a16f7eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250986
