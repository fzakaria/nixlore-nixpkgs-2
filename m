From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localtime: Failed to start GeoClue2 Client
Date: Sun, 18 Jul 2021 14:37:05 +0000
Message-ID: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
localtime service is not starting.

**To Reproduce**
Steps to reproduce the behavior:
1. `services.localtime.enable = true;`

**Expected behavior**
`localtime` should be able to start service

**Additional context**
```
Started Timezone Updater Daemon.
Jul 18 09:23:44 nixo-t14s localtimed[7770]: Failed to start GeoClue2 Client: 'localtimed' disallowed, no agent for UID 1001
Jul 18 09:23:44 nixo-t14s systemd[1]: localtime.service: Main process exited, code=exited, status=1/FAILURE
Jul 18 09:23:44 nixo-t14s systemd[1]: localtime.service: Failed with result 'exit-code'.
```

**Notify maintainers**
@deviant @Mic92 @michaelpj 

**Metadata**
```
asbachb@nixo-t14s  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.2, NixOS, 21.11pre302265.c6c4a3d45ab (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(asbachb): `"nixos-21.05pre286647.4518794ee53, nixos-20.09-20.09.4025.dc326c78a93"`
 - channels(root): `"nixos-21.11pre302265.c6c4a3d45ab, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
* localtime
* geoclue
# a list of nixos modules affected by the problem
module:
* localtime
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130555
