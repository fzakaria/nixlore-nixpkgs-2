From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord and Slack crash if a gnome notification of theirs is clicked
Date: Fri, 20 May 2022 15:16:39 +0000
Message-ID: <173783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173783
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Discord and Slack crash if a gnome notification of theirs is clicked

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have discord or slack open in GNOME
2. Receive a message that generates a notification
3. Click it
4. ...
5. Crash!

### Expected behavior
The application should navigate to the correct page from the notification (like it used to), not crash.

### Additional context
This happens on my NixOS system (chronos) specified by this flake: https://github.com/Sciencentistguy/nixfiles/tree/95e28f80e7df5b8c01e376d9305ad56b4895e974

This is not the first commit that exhibits this bug, but I do not currently have the time to bisect for it.

### Notify maintainers
GNOME:
- @NixOS/gnome 

Discord:
- @ldesgoui 
- @MP2E 
- @devins2518 

Slack:
- @mmahut 
- @maxeaubrey 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.05 (Quokka), 22.05.20220518.52dc75a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173783
