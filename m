From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE will stuck when logging in again after using Firefox
Date: Sat, 02 Jan 2021 16:37:24 +0000
Message-ID: <108234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108234
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
KDE will stuck when logging in after using Firefox

Restarting the `display-manager` service does not workaround the issue.

Additionally, powering down through a terminal will stuck at "stopping X11 server".

**To Reproduce**
Steps to reproduce the behavior:
1. Install KDE (plasma5 and sddm) and Firefox
2. Reboot
3. Log in
4. Open Firefox
5. Close Firefox
5. Log out
6. Try to log in again

**Expected behavior**

KDE should start normally

**Notify maintainers**

@ttuegel @nyanloutre

**Metadata**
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
GitHub: https://github.com/NixOS/nixpkgs/issues/108234
