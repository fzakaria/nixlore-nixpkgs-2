From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice-bin - not launching due to missing GLIBCXX_3.4.30 dependency
Date: Mon, 27 Feb 2023 11:20:24 +0000
Message-ID: <218601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218601
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to launch onlyoffice-bin this message appears in the terminal:
`/nix/store/fgsp7brxrj78r0sc714cg1rrajwdggz4-onlyoffice-desktopeditors-7.2.0/share/desktopeditors/DesktopEditors: /nix/store/fgsp7brxrj78r0sc714cg1rrajwdggz4-onlyoffice-desktopeditors-7.2.0/share/desktopeditors/converter/.system/libstdc++.so.6: version "GLIBCXX_3.4.30" not found (required by /nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib/libicuuc.so.72)
`

### Steps To Reproduce
Steps to reproduce the behavior:
1. install onlyoffice-bin
2. open onlyoffice inside the terminal
3. this message appears and onlyoffice does not launch

### Additional context
I am using the unstable channel.

### Notify maintainers
@nh2 @GTrunSec Can you have a look at this issue please?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/218601
