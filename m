From: "janat08" <janat08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitkraken no shared packages
Date: Fri, 12 Aug 2022 09:53:46 +0000
Message-ID: <186250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186250
X-GitHub-Login: janat08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. : nix-shell -p gitkraken
2. gitkraken

### Build log
```
/usr/share/gitkraken/gitkraken: error while loading shared libraries: libatk-1.0.so.0: cannot open shared object file: No such file or directory
```
### Additional context
wsl 2 debian

### Notify maintainers
@xnwdd @evanjs @arkivm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
jk@jk:~/community-app$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l1993ah8cpzz300p2dmpk7j5nmp4ahq3-nix-info
copying path '/nix/store/l1993ah8cpzz300p2dmpk7j5nmp4ahq3-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.16.3-microsoft-standard-WSL2, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
  - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(jk): `"nixpkgs"`
 - nixpkgs: `/home/jk/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186250
