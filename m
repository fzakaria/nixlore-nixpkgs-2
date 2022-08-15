From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crawl fails to run
Date: Mon, 15 Aug 2022 13:32:09 +0000
Message-ID: <186799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186799
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dungeon Crawl no longer runs. It opens a window and immediately closes itself.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run crawl
2. a window with an image of a warrior briefly appears, then closes

### Additional context
```
$ crawl-tiles 
/nix/store/0hrz3mrfh36b4p4j30mr4bg7b9fmkgsc-crawl-tiles-0.28.0/dat/des/altar/ecumenical.des:32: Map named 'chequers_ecumenical_altar_simple' already loaded at /nix/store/26pvp85wj77yzp3ic903af0i1nypfd76-crawl-0.24.0-tiles/dat/des/altar/altar.des:405

$
```

### Notify maintainers
@abbradar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.1806.e732e1fdbf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware"`
 - channels(adam): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186799
