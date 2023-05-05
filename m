From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: futhark
Date: Fri, 05 May 2023 14:39:13 +0000
Message-ID: <230127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230127
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *futhark*

### Build log
```
<no location info>: error:
    <command line>: /nix/store/js0wf10x2hadd3fnd9i6j8l56wdn634v-language-c-quote-0.13.0.1/lib/ghc-9.2.7/x86_64-linux-ghc-9.2.7/libHSlanguage-c-quote-0.13.0.1-KfWcD4Bd2sC5r3CSAb4Aab-ghc9.2.7.so: invalid ELF header
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05.20230504.0d8145a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(dennis): `"nixpkgs"`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/dennis/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230127
