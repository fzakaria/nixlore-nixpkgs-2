From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calamares Installer: include config in package
Date: Tue, 03 May 2022 17:39:29 +0000
Message-ID: <171422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171422
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i try to run the program from the package it fails:

```
[nix-shell:~/.cache/nixpkgs-review/pr-161788]$ results/calamares/bin/calamares 
19:21:22 [1]: static Calamares::Settings* Calamares::Settings::init(bool)
    ERROR: Cowardly refusing to continue startup without settings. 
     "/nix/store/j14061yzi80b78yi93i9ld4rzy5q2ib5-calamares-3.2.56/etc/calamares/settings.conf" 
     "/nix/store/j14061yzi80b78yi93i9ld4rzy5q2ib5-calamares-3.2.56/share/calamares/settings.conf" 
19:21:22 [1]: static Calamares::Settings* Calamares::Settings::init(bool)
    ERROR: FATAL: none of the expected configuration file paths exist. 
```

Can we include our config, so we can just start it from the current system to see if it starts? That would help with review of further updates.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@vlinkz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171422
