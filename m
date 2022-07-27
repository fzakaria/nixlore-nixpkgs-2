From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoUpgrade: add a setting to send a notification to the user about upgrades being ready
Date: Wed, 27 Jul 2022 17:37:44 +0000
Message-ID: <183122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183122
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, the autoUpgrade module/options just let you set a time when the system will reboot, if unset nothing will happen but the system will still upgrade.
So, getting an option that sends a notification to the user telling them that upgrades are ready so they can reboot on their own accord would be also great to have.

### Notify maintainers
Last person that touched the autoUpgrade.nix file was @dasJ (there is no "maintainers" line on the file.)
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13-zen1, NixOS, 22.11 (Raccoon), 22.11pre393800.e494a908e88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183122
