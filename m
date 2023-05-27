From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cantor: cantor_rserver error while loading shared libraries libR.so
Date: Sat, 27 May 2023 12:21:48 +0000
Message-ID: <234421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234421
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
can't run R syntax, because `cantor_rserver` can't run properly.

### Steps To Reproduce
Steps to reproduce the behavior:

1. install cantor
2. choose R
3. type `license()`
4. run (evaluate worksheet) or Ctrl+E. (loading is just flickering)

### Expected behavior

can run R syntax.

### Screenshots

![Screenshot_20230527_190719](https://github.com/NixOS/nixpkgs/assets/45872139/42250471-0569-486e-8cd2-f5333d63260c)
![Screenshot_20230527_190800](https://github.com/NixOS/nixpkgs/assets/45872139/24295606-c964-4d85-9dc0-2602ad244e29)

### Additional context

#### R
```
➜  ~ R

R version 4.2.3 (2023-03-15) -- "Shortstop Beagle"
Copyright (C) 2023 The R Foundation for Statistical Computing
Platform: x86_64-pc-linux-gnu (64-bit)

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

  Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.
> 
Save workspace image? [y/n/c]: n
➜  ~ 
```
#### Cantor
```
➜  ~ cantor
/nix/store/7a116h84jhbz209ngk4bslkahirdrybl-cantor-23.04.1/bin/cantor_rserver: error while loading shared libraries: libR.so: cannot open shared object file: No such file or directory
➜  ~
```
### Notify maintainers

@hqurve

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.3, NixOS, 23.05 (Stoat), 23.05beta114.3e01645c40b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234421
