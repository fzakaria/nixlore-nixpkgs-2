From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run webpack
Date: Fri, 05 May 2023 10:48:25 +0000
Message-ID: <230090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230090
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Despite `webpack` and `webpack-cli` being available, the `webpack` command won't run, saying `webpack-cli` needs to be installed. (and installation fails)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p nodePackages.npm nodePackages.webpack --command webpack`
2. answer "yes" or "no

Also fails the same way:
`nix-shell -p nodePackages.npm nodePackages.webpack nodePackages.webpack-cli --command webpack`

### Expected behavior
`webpack` should run and do the build.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-7-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(pierre): `"nixgl, nixos, nixos-21.05-21.05, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/pierre/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230090
