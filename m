From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sat, 15 Apr 2023 21:38:15 +0000
Message-ID: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a system with GNOME 44
2. `nix shell nixpkgs#gnome.gnome-boxes`
3. Select Debian 11 x86_64 (netinst)
4. Crash!

### Expected behavior
No crash

### Screenshots
_No_

### Additional context
_No_

### Notify maintainers

@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.20230412.fe2ecaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/smqnlsl2d5b0ig64dp61hf0hjn5f91bg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226355
