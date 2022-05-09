From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siesta: sh: line 1: /bin/rm: No such file or directory
Date: Mon, 09 May 2022 13:19:20 +0000
Message-ID: <172189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172189
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
[nix-shell:~/.cache/nixpkgs-review/pr-172182]$ results/siesta/bin/siesta --help
sh: line 1: /bin/rm: No such file or directory
Siesta Version  : 4.1.5
Architecture    : unknown
Compiler version: GNU Fortran (GCC) 11.3.0
Compiler flags  : gfortran -fallow-argument-mismatch
PP flags        : -DFC_HAVE_ABORT
Libraries       :  -lblas -llapack
SERIAL version

* Running in serial mode
>> Start of run:   9-MAY-2022  15:15:25

                           ***********************       
                           *  WELCOME TO SIESTA  *       
                           ***********************       

reinit: Reading from standard input
reinit: Dumped input in INPUT_TMP.55270
************************** Dump of input data file ****************************
^C
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@markuskowa

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"home-manager-21.11.tar.gz, nixos, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/home/davidak/.cache/nixpkgs-review/pr-172182/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172189
