From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.go,pkgsStatic.go: build fails
Date: Mon, 19 Sep 2022 16:14:31 +0000
Message-ID: <191941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191941
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#pkgsMusl.go
2. nix build .#pkgsStatic.go

### Build log

* nix build .#pkgsMusl.go
  [logs](https://termbin.com/ra65)
  ![image](https://user-images.githubusercontent.com/5861043/191064073-1b349e50-fd1f-4e27-9aa9-f31d9e3d015f.png)

  Notice: Musl error is related to package: `bootstrap116`

* nix build .#pkgsStatic.go
  [logs](https://termbin.com/nv1i2)
  ![image](https://user-images.githubusercontent.com/5861043/191067253-085e61c8-4c4a-42a9-b602-36a25e93ce29.png)

### Notify maintainers

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11.20220918.f677051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(intj): `""`
 - nixpkgs: `/nix/store/fr68dr66gmggn62jir7vp1bcnignwxp9-source`
```
Pending:
* Mark `go` as broken for static & musl.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191941
