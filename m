From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeswitch python module
Date: Mon, 17 Apr 2023 05:00:24 +0000
Message-ID: <226585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226585
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would like to be able to use the `mod_python` module with freeswitch for Python support.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Attempt to build with modules containing `languages.python`.

### Expected behavior

It should work. Even better, more modules should maybe be supplied with the standard distribution. Or maybe somehow split up into another package or something.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Trying to  do this myself, so far without success.

Possible configure required the `-with-python3` flag. Not 100% sure yet.

Suspect this might be an issue also: https://github.com/signalwire/freeswitch/issues/1479

Using Python3.9 solves this but then I get other (maybe unrelated?) build issues, such as it trying to execute `/libtool`for some unknown reason.

### Notify maintainers

@misuzu 

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3221.328c9c6f597`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(brian): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226585
