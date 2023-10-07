From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rstudio-server
Date: Sat, 07 Oct 2023 23:07:47 +0000
Message-ID: <259651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259651
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```sh
nix build nixpkgs/d09cd1d7d177a30af5b2efbbc853842b6af9f546#rstudio-server 
```
### Build log

https://gist.githubusercontent.com/lelgenio/193d5bd320325df0f460385b09171b52/raw/dbd1831d299396f6c81ab95b8f93c2b420d2bced/gistfile1.txt

### Notify maintainers

@ciil @cfhammill

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20230924.261abe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/dn5wzc9a8hrpml66i6kz5f3q6dr3jjmk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259651
