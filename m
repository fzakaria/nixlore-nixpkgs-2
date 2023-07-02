From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: bwrap: can't chdir to $PWD: no such file or directory
Date: Sun, 02 Jul 2023 18:50:54 +0000
Message-ID: <241151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241151
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I’m trying to follow ESP-home’s [getting started](https://esphome.io/guides/getting_started_command_line.html) guide. Having noticed that `nix-shell -p esphome` exists, I was hopeful for a straightforward experience.

Instead, the `esphome run` command fails with the following error:

```
INFO ESPHome 2023.5.5
INFO Reading configuration ./esphome.yaml...
INFO Generating C++ source...
INFO Core config or version changed, cleaning build files...
INFO Compiling app...
bwrap: Can't chdir to $PWD: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `esphome wizard nixrepro.yaml`
2. Run `esphome run nixrepro.yaml` or `esphome compile nixrepro.yaml` with the yaml file you created with the wizard.

### Expected behavior

The ESP-home firmware builds/gets uploaded.

### Screenshots

N/A

### Additional context

M/A

### Notify maintainers

@globin @mweinelt

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.11 (Tapir), 23.11.20230614.ba1a6ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(nagisa): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241151
