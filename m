From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: d2 fails to generate PNG images
Date: Wed, 14 Dec 2022 11:05:14 +0000
Message-ID: <206055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206055
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Generating PNG images fails with an error message.

### Steps To Reproduce

Run the following in bash or zsh:
```console
$ d2 <(echo 'x -> y') out.png
err: failed to install Playwright: could not install driver: could not install driver: could not check if driver is up2date: could not run driver: exit status 1
```
### Expected behavior

`out.png` is produced.

### Notify maintainers

@dit7ya

### Additional context

The error appears with version 0.1.0 and recent 0.1.1.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10, NixOS, 23.05 (Stoat), 23.05.20221213.4a6310f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(wsh): `""`
 - nixpkgs: `/home/wsh/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206055
