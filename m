From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: fix build issues with cargo-auditable #253911
Date: Sat, 09 Sep 2023 07:45:25 +0000
Message-ID: <254087.c1712448809@nixpkgs.nixlore.dev>
In-Reply-To: <254087@nixpkgs.nixlore.dev>
References: <254087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254087#issuecomment-1712448809
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually added the `fix-cargo-auditable.patch` to my flake based home-manager setup. Would this be sort of count as a "confirmation of the fix"?

Edit: update with `nix-info`
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.10, NixOS, 23.11 (Tapir), 23.11.20230906.0bffda1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(vuimuich): `""`
 - nixpkgs: `/nix/store/vm2xa6ksffj4q96wikraqsrd14j6lhxy-source`
 ```
