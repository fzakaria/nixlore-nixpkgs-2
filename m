From: "rvanlaar" <rvanlaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install pgloader
Date: Tue, 04 May 2021 13:59:58 +0000
Message-ID: <121696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121696
X-GitHub-Login: rvanlaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pgloader has a compilation error during install

**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --update
2. nix-env -iA nixpkgs.pgloader
3. watch error

**Expected behavior**
I expect pgloader to build and install

**Screenshots**
This is the error it crashes with:
```Fatal COMPILE-FILE-ERROR:
  COMPILE-FILE-ERROR while
  compiling #<IRONCLAD-SOURCE-FILE "ironclad" "src" "opt" "sbcl" "x86oid-vm">
make: *** [Makefile:47: bin/pgloader] Error 1
builder for '/nix/store/2jsj29xr5zw9jaw04y2by9zggwsz67g3-pgloader-3.6.2.drv' failed with exit code 2
error: build of '/nix/store/2jsj29xr5zw9jaw04y2by9zggwsz67g3-pgloader-3.6.2.drv' failed
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@mguentner

**Metadata**
```nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info
copying path '/nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0-50-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(roland): `"nixpkgs-21.05pre286925.3e62e383f4b, nixos-20.03-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/home/roland/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121696
