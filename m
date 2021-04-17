From: "mamciek" <mamciek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nnn fails to install on darwin (MacOS) because of archivemount dependency
Date: Sat, 17 Apr 2021 16:41:52 +0000
Message-ID: <119728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119728
X-GitHub-Login: mamciek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nnn fails to install on MacOs (darwin) because archivemount is not supported on darwin platform

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p nnn
```
error: Package ‘archivemount-0.9.1’ in /nix/store/9xg5s5yk4kjw6f00ps0ync2xq56n4866-nixpkgs-21.05pre282987.294d1925af6/nixpkgs/pkgs/tools/filesystems/archivemount/default.nix:18 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

**Notify maintainers**
@jfrankenau @Br1ght0ne @sikmir @tomberek @siraben

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(maciej.mazur): `"home-manager, nixpkgs-21.05pre282987.294d1925af6"`
 - nixpkgs: `/Users/maciej.mazur/.nix-defexpr/channels/nixpkgs`
 ```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:  nixpkgs/pkgs/applications/misc/nnn
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119728
