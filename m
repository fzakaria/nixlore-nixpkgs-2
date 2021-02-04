From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlsh: 3.4.5 -> 4.5.0
Date: Thu, 04 Feb 2021 19:35:01 +0000
Message-ID: <111949.c773554019@nixpkgs.nixlore.dev>
In-Reply-To: <111949@nixpkgs.nixlore.dev>
References: <111949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111949#issuecomment-773554019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111949` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- diffoscope: log was empty

3 packages built:

- python37Packages.tlsh
- python38Packages.tlsh
- python39Packages.tlsh
```
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- 
nixbuilder for '/nix/store/mikmbqjj49ppfjzfk3sgb7zxmlqldg0j-e2fsprogs-1.45.6.drv' failed with exit code 2; last 10 log lines:
/nix/store/2c9kjj14qhns6cd28cmm51jvy74yk4c4-Libsystem-osx-10.12.6/include/sys/_types/_off_t.h:30:25: note: 'off_t' declared here
typedef __darwin_off_t          off_t;
^
1 error generated.
make[2]: *** [Makefile:611: imager.o] Error 1 
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/private/tmp/nix-build-e2fsprogs-1.45.6.drv-0/e2fsprogs-1.45.6/lib/ext2fs'
make[1]: *** [Makefile:445: all-libs-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-e2fsprogs-1.45.6.drv-0/e2fsprogs-1.45.6'
make: *** [Makefile:366: all] Error 2
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nix1 dependencies of derivation '/nix/store/291ricwi43wxd34adg4ypqirx8b3wy30-diffoscope-163.drv' failed to build
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nix1 dependencies of derivation '/nix/store/wcr9780gc1z6dy5y2kwfc2nm86bjxjw7-env.drv' failed to build
```
