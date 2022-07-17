From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: corrupted sound with linux 5.18.10
Date: Sun, 17 Jul 2022 09:52:35 +0000
Message-ID: <181830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181830
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Yesterday I've updated my NixOS 22.05 and it started making strange "scratchy" sounds, especially from notifications, but also at the start of playing any sound. Other peoples seems to have the same issue and seems to be due to the kernel https://forums.linuxmint.com/viewtopic.php?t=377153.

I'm using `pkgs.linuxPackages_latest` and the current kernel is 5.18.10.  My previous configuration was using 5.18.6 and had no problems.

### Notify maintainers
@TredwellGit , @Ma27 , @NeQuissimus , @alyssais 

### Metadata
Note that I run the below command after rolling back. There is no change in the configuration of the system, only updates.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6, NixOS, 22.05 (Quokka), 22.05.1257.cd90e773eae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181830
