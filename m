From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zlint: init at 3.4.0
Date: Fri, 18 Nov 2022 16:54:54 +0000
Message-ID: <201537.c1320280890@nixpkgs.nixlore.dev>
In-Reply-To: <201537@nixpkgs.nixlore.dev>
References: <201537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201537#issuecomment-1320280890
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build /nix/store/axhgyqdmpr9h3x4s0b4fsnnaa2kni1hz-source.drv --check
checking outputs of '/nix/store/axhgyqdmpr9h3x4s0b4fsnnaa2kni1hz-source.drv'...
exporting https://github.com/zmap/zlint.git (rev v3.4.0) into /nix/store/fp5p9nmpjn3k61df75dr37zrv3vnman9-source
Initialized empty Git repository in /nix/store/fp5p9nmpjn3k61df75dr37zrv3vnman9-source/.git/
remote: Enumerating objects: 1431, done.
remote: Counting objects: 100% (1431/1431), done.
remote: Compressing objects: 100% (1003/1003), done.
remote: Total 1431 (delta 652), reused 1039 (delta 422), pack-reused 0
Receiving objects: 100% (1431/1431), 2.00 MiB | 2.65 MiB/s, done.
Resolving deltas: 100% (652/652), done.
From https://github.com/zmap/zlint
 * tag               v3.4.0     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 1430, done.
Counting objects: 100% (1430/1430), done.
Compressing objects: 100% (1424/1424), done.
Writing objects: 100% (1430/1430), done.
Total 1430 (delta 623), reused 764 (delta 0), pack-reused 0
Enumerating objects: 1430, done.
Nothing new to pack.
/nix/store/fp5p9nmpjn3k61df75dr37zrv3vnman9-source
$ nix-build /nix/store/axhgyqdmpr9h3x4s0b4fsnnaa2kni1hz-source.drv --check
checking outputs of '/nix/store/axhgyqdmpr9h3x4s0b4fsnnaa2kni1hz-source.drv'...
exporting https://github.com/zmap/zlint.git (rev v3.4.0) into /nix/store/fp5p9nmpjn3k61df75dr37zrv3vnman9-source
Initialized empty Git repository in /nix/store/fp5p9nmpjn3k61df75dr37zrv3vnman9-source/.git/
remote: Enumerating objects: 1431, done.
remote: Counting objects: 100% (1431/1431), done.
remote: Compressing objects: 100% (1003/1003), done.
remote: Total 1431 (delta 652), reused 1040 (delta 422), pack-reused 0
Receiving objects: 100% (1431/1431), 2.00 MiB | 3.90 MiB/s, done.
Resolving deltas: 100% (652/652), done.
From https://github.com/zmap/zlint
 * tag               v3.4.0     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 1430, done.
Counting objects: 100% (1430/1430), done.
Compressing objects: 100% (1424/1424), done.
Writing objects: 100% (1430/1430), done.
Total 1430 (delta 623), reused 764 (delta 0), pack-reused 0
Enumerating objects: 1430, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/axhgyqdmpr9h3x4s0b4fsnnaa2kni1hz-source.drv':
         specified: sha256-1T8WAWsivSEB2xVEM+GpWJuD3DGXPa9uNpuN6/ABsns=
            got:    sha256-se8Z31dBhoarqouFkVjOPIG86K5G/VabIKT9V6RgRKM=
```
