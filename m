From: "wei-yuhang" <wei-yuhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termius: requested URL returned error 403
Date: Sat, 10 Jul 2021 10:31:34 +0000
Message-ID: <129836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129836
X-GitHub-Login: wei-yuhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`termius` cannot be installed because the requested URL returned error 403.

**To Reproduce**
Steps to reproduce the behavior:
`nix-env -iA nixos.termius`

**Expected behavior**
`termius` should be installed.

**Screenshots**
Relevant logs are as below:
```
building '/nix/store/2q6jql1vd8hgfpw1rbwncra1y8ffqscv-unit-nix-daemon.service.drv'...

trying https://deb.termius.com/pool/main/t/termius-app/termius-app_7.1.0_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 403
error: cannot download termius-app_7.1.0_amd64.deb from any mirror
```

**Additional context**


**Notify maintainers**
@Br1ght0ne @misuzu @Th0rgal 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1353.c06613c25df (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129836
