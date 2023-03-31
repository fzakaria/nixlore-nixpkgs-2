From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Fri, 31 Mar 2023 13:40:46 +0000
Message-ID: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot save files that are only editable by root in sublime text 4, such as `/etc/nixos/configuration.nix`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open file in sublime text 4 (package `sublime4`, command `subl [filename]` when run as non-root user in the sudo group)
2. change something
3. hit ctrl+s

### Expected behavior
Dialog to enter sudo password appears

### Screenshots
![image](https://user-images.githubusercontent.com/1584478/229134979-d747b6c6-8834-4fac-b873-017f4dc65028.png)

### Notify maintainers
@jtojnar @wmertens @demin-dmitriy @zimbatm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
╭─mstaff@platte-kiste ~ 
╰─$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                    1 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05pre469092.9a6aabc4740`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224074
