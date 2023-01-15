From: "mskf1383" <mskf1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scilab unable to load shared library libtinfo.so.5
Date: Sun, 15 Jan 2023 14:04:02 +0000
Message-ID: <210916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210916
X-GitHub-Login: mskf1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run Scilab it shows this error and does not run:
```console
scilab-bin: error while loading shared libraries: libtinfo.so.5: cannot open shared object file: No such file or directory
```
This fixed when I installed `libtinfo5` from APT.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `scilab-bin`
2. Run `scilab`

### Expected behavior
Run.

### Additional context
`libtinfo` is not in nix repository.

### Notify maintainers

@wegank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-1-amd64, Debian GNU/Linux, noversion, nobuild`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210916
