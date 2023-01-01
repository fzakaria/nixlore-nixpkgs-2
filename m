From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 8.9.1 -> 9.0.0
Date: Sun, 01 Jan 2023 18:35:22 +0000
Message-ID: <206240.c1368505302@nixpkgs.nixlore.dev>
In-Reply-To: <206240@nixpkgs.nixlore.dev>
References: <206240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206240#issuecomment-1368505302
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be broken.

```console
> gitkraken
[3342025:0101/193445.002900:FATAL:fork_and_spawn.cc(196)] posix_spawn: No such file or directory (2)
[3342019:0101/193445.015949:ERROR:sandbox_linux.cc(377)] InitializeSandbox() called with multiple threads in process gpu-process.

> gitkraken --version
9.0.0

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 23.05 (Stoat), 23.05.20221229.677ed08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1psqy3qnsxj0kzmfcf67hwiz7aa8kb9b-source`
```
