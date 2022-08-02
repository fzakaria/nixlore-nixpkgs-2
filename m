From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jabref: File open dialog results in crash due to missing GSettings schema path
Date: Tue, 02 Aug 2022 17:30:38 +0000
Message-ID: <184857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184857
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
File open dialog results in crash due to missing GSettings schema path. This seems similar to https://github.com/NixOS/nixpkgs/issues/184652.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `jabref`
2. Click on "Open library" icon
3. `(java:55735): GLib-GIO-ERROR **: 19:28:22.222: No GSettings schemas are installed on the system`

### Expected behavior
File open dialog opens.

### Notify maintainers
@linsui @gebner 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.05 (Quokka), 22.05.2065.9370544d849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(fps): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184857
