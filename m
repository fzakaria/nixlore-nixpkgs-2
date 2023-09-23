From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python38.pkgs.numpy
Date: Sat, 23 Sep 2023 17:43:49 +0000
Message-ID: <256939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256939
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix build nixpkgs#python38.pkgs.numpy`

### Build log
```
 > building
 > Executing setuptoolsBuildPhase
 > Traceback (most recent call last):
 >   File "nix_run_setup", line 8, in <module>
 >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
 >   File "setup.py", line 22, in <module>
 >     raise RuntimeError("Python version >= 3.9 required.")
 > RuntimeError: Python version >= 3.9 required.
```
### Additional context

fails to build in master and nixos-unstable branches,
builds fine on nixos-23.05 branch

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.05 (Stoat), 23.05.20230805.9607b91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/97s3080dx00wbygfki2nyqhjg97pl6bc-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256939
