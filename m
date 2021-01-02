From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot change file type associations in KDE
Date: Sat, 02 Jan 2021 17:14:55 +0000
Message-ID: <108240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108240
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Changing file type associations in KDE has no effect.

**To Reproduce**
Steps to reproduce the behavior:
1. Install two text editors (e.g., kate and gedit)
2. Using Dolphin, create an empty text file.
3. Right click, "properties"
4. "File type options"
5. Change the default application to open text files.
6. Save the settings and close the properties window.
7. Open the text file

Changing the settings using the System Settings application produces the same result.

**Expected behavior**
The file should open with the newly set default application. Instead it opens with the previous one.

**Notify maintainers**

@ttuegel

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(eduardosm): `""`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108240
