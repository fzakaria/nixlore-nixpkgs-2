From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broadcom-sta fails to build
Date: Mon, 28 Mar 2022 06:12:02 +0000
Message-ID: <166035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166035
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`broadcom-sta` fails to build when I tried to execute `nixos-rebuild switch --upgrade`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];`

### Expected behavior
`configuration.nix` should build successfully.

### Screenshots
![image](https://user-images.githubusercontent.com/10338031/160335087-e00e5767-b88c-4d21-9212-ff78d9cec215.png)

### Additional context
```console
[user@system:~]$ sudo nixos-rebuild switch --upgrade --verbose > nix.log 2>&1
```
[nix.log](https://github.com/NixOS/nixpkgs/files/8359991/nix.log)

### Notify maintainers
There are no maintainers for `broadcom-sta` anymore, so I'll instead mention the last contributors. 
@SebastienWae
@teto

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/5c9ixzdc3yr5yknb9axn2adagpi13m1n-bash-interactive-5.1-p16-dev
copying path '/nix/store/5c9ixzdc3yr5yknb9axn2adagpi13m1n-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.15, NixOS, 22.05 (Quokka), 22.05pre362445.9bc841fec1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(oscar): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166035
