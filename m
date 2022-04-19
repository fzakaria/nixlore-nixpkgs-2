From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 19 Apr 2022 21:37:41 +0000
Message-ID: <158486.c1103197822@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1103197822
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos with `programs.singularity.package = pkgs.singularity;`

```
ensure-all-wrappers-paths-exist> Checking that Nix store paths of all wrapped programs exist... FAIL
ensure-all-wrappers-paths-exist> The path /nix/store/s8x1s4dzhx65bhqc5xi3xyjlvr65l0lc-singularity-legacy-3.8.6/libexec/singularity/bin/starter-suid.orig does not exist!
ensure-all-wrappers-paths-exist> Please, check the value of `security.wrappers."singularity-suid".source`.
ensure-all-wrappers-paths-exist>
error: builder for '/nix/store/iiq32iqk8n1v16qcgh301qrsasd0ia17-ensure-all-wrappers-paths-exist.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ghhwqsdawvdpfk5l1rkqlaj08kbhk3l7-nixos-system-
```
