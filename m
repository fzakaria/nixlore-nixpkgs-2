From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikv: init at 6.3.0
Date: Tue, 24 Oct 2023 07:31:14 +0000
Message-ID: <195328.c1776673266@nixpkgs.nixlore.dev>
In-Reply-To: <195328@nixpkgs.nixlore.dev>
References: <195328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195328#issuecomment-1776673266
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took this, updated to `7.4.0` and attempted to build. I'm seeing:

```
ERROR: The Cargo.lock contains git dependencies

This is currently not supported in the fixed-output derivation fetcher.
Use cargoLock.lockFile / importCargoLock instead.

error: builder for '/nix/store/n1rsh98plfgwlrlkfr4d9z9j5959sdz6-tikv-server-7.4.0-vendor.tar.gz.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/hm47kmx1g59kbfidw07l3hvpc42447kd-tikv-server-7.4.0.drv' failed to build
```

Any clues on how to resolve? I'm happy to try and help get this building and merged.
