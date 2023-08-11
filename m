From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moodle: add missing plugin types
Date: Fri, 11 Aug 2023 22:52:56 +0000
Message-ID: <248603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248603
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Missing plugin types at Moodle package. I would like to add the following plugin types: https://docs.moodle.org/dev/Plugin_types .   

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a Moodle plugin using `pkgs.moodle-utils.buildMoodlePlugin`;
2. Set Moodle plugin type to one of the available [here](https://docs.moodle.org/dev/Plugin_types), but at the [Moodle package](https://github.com/NixOS/nixpkgs/blob/b4991a05386ad4aa9a49a132452d7a39aa08c1cf/pkgs/servers/web-apps/moodle/default.nix) is missing some types.

### Expected behavior
Be possible to create and add the plugin. Add the missing to plugin types to the package.

### Notify maintainers

@freezeboy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05.20230723.ac1acba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - channels(user): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248603
