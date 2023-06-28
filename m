From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: teams_1.5.00.23861_amd64.deb, webarchive mirror too slow
Date: Wed, 28 Jun 2023 21:40:18 +0000
Message-ID: <240418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch`  
2.  
 ```
[nix@nixos:~/Documents/Repository/Docker] sudo nixos-rebuild switch  
[sudo] password for nix: 
building Nix...
building the system configuration...
these 14 derivations will be built:
  /nix/store/r74qibn660f03vv0awsjazvlz5g5b4ap-teams_1.5.00.23861_amd64.deb.drv
  /nix/store/7c4c7rm4f5zdx5l5m720mcs5vh0bxwl1-teams-1.5.00.23861.drv
  /nix/store/vi690wvalpvima56dgp04kq54pvw6vyc-system-path.drv
  /nix/store/73g7kap9ccyf8y86bwljnvhx3fic8jzr-unit-accounts-daemon.service.drv
  /nix/store/sq3rcsb35mf0jl244iblsnzjvivlgl2c-dbus-1.drv
  /nix/store/6gnyk8d3gl83prb839jsh4r787fizasr-X-Restart-Triggers.drv
  /nix/store/qv49hg1fc02z3fairmkl4hp88bshdb9v-unit-dbus.service.drv
  /nix/store/b8xhkgxhczxsch2c2rgwgz9qzbqmfxmi-X-Restart-Triggers.drv
  /nix/store/w54571nl3hf6a90swiidkngrigg4y348-unit-polkit.service.drv
  /nix/store/5y8ja4bdrfxi0f5gjk2wy6cnkr5mb09x-system-units.drv
  /nix/store/s6gj3932x8p4s7pgvic47clj949nj22v-unit-dbus.service.drv
  /nix/store/kkhjpzh4abanw0ss6hwrn7i175kn5z10-user-units.drv
  /nix/store/xxs75sihxblg8r1b0wzsl97cfxyfy10a-etc.drv
  /nix/store/225h1y6rsdvn31hpxi62yb8jfj85cakv-nixos-system-nixos-23.11pre499022.e18dc963075.drv
building '/nix/store/r74qibn660f03vv0awsjazvlz5g5b4ap-teams_1.5.00.23861_amd64.deb.drv'...

trying https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_1.5.00.23861_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://web.archive.org/web/20221130115842if_/https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_1.5.00.23861_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

curl: (56) Recv failure: Connection timed out
error: cannot download teams_1.5.00.23861_amd64.deb from any mirror
error: builder for '/nix/store/r74qibn660f03vv0awsjazvlz5g5b4ap-teams_1.5.00.23861_amd64.deb.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7c4c7rm4f5zdx5l5m720mcs5vh0bxwl1-teams-1.5.00.23861.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vi690wvalpvima56dgp04kq54pvw6vyc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/225h1y6rsdvn31hpxi62yb8jfj85cakv-nixos-system-nixos-23.11pre499022.e18dc963075.drv' failed to build
 ```

### Metadata

```
[nix@nixos:~/Documents/Repository/Cloud-init] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.11 (Tapir), 23.11pre497786.1c9db9710cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240418
