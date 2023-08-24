From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: birdfont crash
Date: Thu, 24 Aug 2023 10:36:05 +0000
Message-ID: <251140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251140
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
birdfont crashes when you try to launch it
```
/nix/store/hmk87c07k064al4h4a65xbwqwxzhq6mz-birdfont-2.32.3/bin/birdfont: error while loading shared libraries: libbirdfont.so.36.0: cannot open shared object file: No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#birdfont

### Expected behavior
the software runs
### Notify maintainers
@dtzWill

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11pre517128.91a22f76cd17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(hive): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251140
