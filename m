From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop - global appmenu is not working
Date: Mon, 27 Feb 2023 10:43:37 +0000
Message-ID: <218592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218592
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The global appmenu in joplin-desktop does not appear on my kde setup. It works with chromium and lots of other applications. Maybe a dependency is missing? (gtk-appmenu or something similar)

### Steps To Reproduce
Steps to reproduce the behavior:
1. install joplin on kde with global menu enabled
2. start joplin
3. only the search button appears in the global menu. The rest of the appmenu is only inside the window

### Notify maintainers

@HugoReeves seems to be the official maintainer. Have a look at this issue please :)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.13-xanmod1, NixOS, 23.05 (Stoat), 23.05pre457956.9952d6bc395`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(reini): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218592
