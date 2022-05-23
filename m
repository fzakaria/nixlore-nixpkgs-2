From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice fails to build on on darwin
Date: Mon, 23 May 2022 01:39:28 +0000
Message-ID: <174063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174063
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
Apparently the DMG download is 404'ing - see below.

Perhaps a different mirror should be  used:
https://download.documentfoundation.org/libreoffice/stable/7.3.3/mac/x86_64/LibreOffice_7.3.3_MacOS_x86-64.dmg.mirrorlist


### Steps To Reproduce
```
▶ nix run nixpkgs#libreoffice
error: builder for '/nix/store/g6z18avdmmv323shzybvjm2ni9dmmhhd-LibreOffice_7.2.5_MacOS_x86_64.dmg.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://download.documentfoundation.org/libreoffice/stable/7.2.5/mac/x86_64/LibreOffice_7.2.5_MacOS_x86_64.dmg
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   316    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download LibreOffice_7.2.5_MacOS_x86_64.dmg from any mirror
       For full logs, run 'nix log /nix/store/g6z18avdmmv323shzybvjm2ni9dmmhhd-LibreOffice_7.2.5_MacOS_x86_64.dmg.drv'.
error: 1 dependencies of derivation '/nix/store/cr1fdxwdx8x2w3112qcp1g1ainsamxax-libreoffice-7.2.5.drv' failed to build

```

### Notify maintainers
@tricktron

### Metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(me): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174063
