From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (n)vim plugins building does not work on unstable
Date: Sun, 14 Nov 2021 18:01:23 +0000
Message-ID: <145980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145980
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
builder for '/nix/store/5mi6qxrksizwnrvfnypxlsqj8mjx0llw-vim-pack-dir.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/irgk3ry0ynqj8nx3v42ry3pcihcl74rk-vim-plugins
  source root is vim-plugins
  patching sources
  configuring
  no configure script, doing nothing
  building
  no Makefile, doing nothing
  installing
  ln: /nix/store/0z4bqi4y3vckw7arfnfs8wp0yzd2mbd9-vim-pack-dir/pack/nixbundle/start/fzf/.: cannot overwrite directory
```

### Steps To Reproduce

Not sure.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.155, NixOS, 21.05.git.9e86f5f7a19 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(m): `""`
 - channels(root): `""`
 - nixpkgs: `/var/src/nixpkgs`
```

Issue exists after updating unstable from 4f6d8095fd51954120a1d08ea5896fe42dc3923b to c5ed8beb478a8ca035f033f659b60c89500a3034

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145980
