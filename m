From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken Haskell package `lsp_2_1_0_0` on `master`
Date: Sat, 19 Aug 2023 03:28:11 +0000
Message-ID: <250091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250091
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
       > Configuring lsp-2.1.0.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > lsp-types >=2.0.1 && <2.1
       >
       For full logs, run 'nix log /nix/store/jr04a76caf59g3cciczn62z9161ls5j4-lsp-2.1.0.0.drv'.


```
### Steps To Reproduce
Steps to reproduce the behavior:
```
nix build nixpkgs/master#haskellPackages.lsp_2_1_0_0

```
### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

No maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console

$ nix-shell -p nix-info --run "nix-info -m"                  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-11-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(peterbecich): `"nixos, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/peterbecich/.nix-defexpr/channels/nixpkgs`



```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250091
