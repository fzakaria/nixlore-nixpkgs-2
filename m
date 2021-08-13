From: "greedy" <greedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unipicker is missing fzf dependency
Date: Fri, 13 Aug 2021 14:23:51 +0000
Message-ID: <133775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133775
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The unipicker program tries to run fzf, but this is not a dependency of the package

### Steps To Reproduce

```console
$ nixFlakes run nixpkgs#unipicker
/nix/store/bgsxgm5p41zimzzi1p1hpg0k6hmpd9p0-unipicker-2.0.1/bin/unipicker: line 72: fzf: command not found
```

### Expected behavior
unipicker shows its UI

### Notify maintainers
@karthikiyengar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l48zy6wnzbd8izij62hcv86zza3zvdl3-nix-info
copying path '/nix/store/l48zy6wnzbd8izij62hcv86zza3zvdl3-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.13-300.fc34.x86_64, Fedora, 34 (Workstation Edition)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixpkgs-21.11pre300649.3e0ce8c5d47"`
 - channels(gereedy): `"home-manager, nixpkgs-21.11pre307646.2995a644bfa"`
 - nixpkgs: `/home/gereedy/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: unipicker
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133775
