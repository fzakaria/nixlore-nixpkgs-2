From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix builds of my packages w/glibc-2.32
Date: Wed, 21 Oct 2020 08:52:35 +0000
Message-ID: <101240.c713416512@nixpkgs.nixlore.dev>
In-Reply-To: <101240@nixpkgs.nixlore.dev>
References: <101240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101240#issuecomment-713416512
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah would like to test it, but I can't even fetch the source properly (to reproduce the build failure, I tried building on 9085a724fdd7668f6e59abd9dfc7aef4e1dde3dd first):

```
source> Initialized empty Git repository in /nix/store/w6hzm7z8i5k25vmi77clc70zakxbmdj5-source/Externals/BugTrap/.git/
source> remote: Enumerating objects: 42, done.
source> remote: Counting objects: 100% (42/42), done.
source> remote: Compressing objects: 100% (33/33), done.
source> remote: Total 1099 (delta 15), reused 16 (delta 9), pack-reused 1057
source> Receiving objects: 100% (1099/1099), 7.49 MiB | 8.01 MiB/s, done.
source> Resolving deltas: 100% (543/543), done.
source> From https://github.com/OpenXRay/BugTrap
source>  * [new branch]      master     -> origin/master
source>  * [new tag]         v1.4.2     -> v1.4.2
source>  * [new tag]         v1.4.3     -> v1.4.3
source>  * [new tag]         v1.4.4     -> v1.4.4
source>  * [new tag]         v1.4.5     -> v1.4.5
source>  * [new tag]         v1.4.6     -> v1.4.6
source>  * [new tag]         v1.4.7     -> v1.4.7
source>  * [new tag]         v1.4.8     -> v1.4.8
source> fatal: reference is not a tree: 28c7928927ba05661ecdb2e4ff870dfaed0ac763
source> Unable to checkout 28c7928927ba05661ecdb2e4ff870dfaed0ac763 from https://github.com/OpenXRay/BugTrap.git.
error: --- Error --- nix-daemon
builder for '/nix/store/k6q2c29g3313wj5zszb96kc85c15cgw8-source.drv' failed with exit code 1
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/v72c6sikb3qghz773sna8bxsa7408q9r-OpenXRay-730-july-preview.drv' failed to build
```
