From: "dmarcoux" <dmarcoux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: escript is not in $PATH
Date: Tue, 06 Dec 2022 13:20:11 +0000
Message-ID: <204781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204781
X-GitHub-Login: dmarcoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing Erlang with `beam.packages.erlangR25`, `escript` is not in $PATH.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `beam.packages.erlangR25`
2. Try to execute `escript`, it's not in $PATH

### Expected behavior
I would expect `escript` to be in $PATH, so I could call it directly without having to provide the path from the Nix store.

### Notify maintainers
From _team.beam.members_:
@ankhers @Br1ght0ne @DianaOlympos @gleber @happysalada @minijackson @yurrriq

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.466.596a8e828c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204781
