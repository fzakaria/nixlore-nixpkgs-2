From: "td5038" <td5038@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-workspaces won't evaluate: shows up as missing
Date: Fri, 08 Apr 2022 02:33:56 +0000
Message-ID: <167806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167806
X-GitHub-Login: td5038
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
plasma-workspaces is not getting evaluated during a rebuild of NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a complete KDE Plasma
2. Implement the ksysguard alias workaround
3. Wait, and watch nixos-rebuild fail

### Expected behavior
I expected to have a new NixOS configuration

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ttuegel @nyanloutre
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.108, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336824.ccb90fb9e11"`
 - channels(zjcadmin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167806
