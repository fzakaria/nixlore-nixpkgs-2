From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osu-lazer-bin: unable to open URLs
Date: Fri, 11 Aug 2023 04:11:47 +0000
Message-ID: <248461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248461
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
to register a new account the game tries to open an URL in the browser, but fails (https://github.com/ppy/osu/issues/24498)
this can be tested by opening a URL from news

### Steps To Reproduce
Steps to reproduce the behavior:
1. start osu!
2. open menu
3. click last item and scroll down
4. click version
5. click on a link in the news
6. click "Yes" in dialog
7. nothing happens

### Expected behavior

Be able to open URLs.

### Screenshots

![osu_2023-08-11_05-50-30](https://github.com/NixOS/nixpkgs/assets/91113/b7bb92fc-fedc-409b-b9ee-c99b702d5d0c)

### Additional context
It works with the osu-lazer (not -bin) package.

So the **workaround** is to use it to create a new account and then use the other to play.

### Notify maintainers

@delan @stepbrobd

### Metadata

using latest version from unstable with `snow run osu-lazer-bin`

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.8, NixOS, 22.11 (Raccoon), 22.11.4588.93fddcf640c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248461
