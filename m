From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs manual: warning: lib.readPathsFromFile is deprecated
Date: Mon, 15 Mar 2021 21:26:25 +0000
Message-ID: <116472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116472
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I get this warnings when opening nix-shell for manual:
```
[davidak@gaming:~/code/nixpkgs/doc]$ nix-shell 
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
these derivations will be built:
  /nix/store/9zz2jxwyb2abix1fy24hpdkxd3caa92j-epub.xsl.drv
  /nix/store/cd41m3dip3ygi6s2mfv066cc0jzq0x9l-xhtml.xsl.drv
  /nix/store/qcg7k535a5rs3rkf4kzz93rdcvn904s4-locations.xml.drv
  /nix/store/iwvmrda8ypzg6h4wqh90xnivmb1myf9h-nixpkgs-lib-docs.drv
  /nix/store/68v6x94cpnvnbaynch6g7ncwl7647sdv-doc-support.drv
these paths will be fetched (351.53 MiB download, 675.01 MiB unpacked)
...
```
It still works.

This was first mentioned in https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-786770936

Might get fixed by https://github.com/NixOS/nixpkgs/pull/108063

**To Reproduce**
Steps to reproduce the behavior:
1. Follow [Contributing to this documentation](https://nixos.org/manual/nixpkgs/unstable/#chap-contributing)

**Expected behavior**
no warnings

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.2, NixOS, 21.05pre274338.102eb68ceec (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre274338.102eb68ceec, nixos-hardware, nixos-unstable-21.05pre274338.102eb68ceec"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116472
