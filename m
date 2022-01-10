From: "wildthyme" <wildthyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.lxml version is 4.7.1 but calibre-web insists on lxml<4.7.0
Date: Mon, 10 Jan 2022 23:20:27 +0000
Message-ID: <154352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154352
X-GitHub-Login: wildthyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Perhaps the requirement ought to be changed upstream. Attempting to build calibre-web returns
```
ERROR: Could not find a version that satisfies the requirement lxml<4.7.0,>=3.8.0 (from calibreweb) (from versions: none)
ERROR: No matching distribution found for lxml<4.7.0,>=3.8.0
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.calibre-web.enable = true`

### Notify maintainers
@pborzenkov

### Metadata
```console
λ ~/ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154352
