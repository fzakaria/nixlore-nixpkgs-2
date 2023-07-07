From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Fri, 07 Jul 2023 20:55:50 +0000
Message-ID: <242108.c1626094019@nixpkgs.nixlore.dev>
In-Reply-To: <242108@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#issuecomment-1626094019
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/jq3vqh8g07ssnigy7vj7iwv1gfcki5vr-cctools-port-973.0.1/libexec/as/x86_64/as: this system assembler is deprecated. Please migrate to the clang integrated assembler (`as -q').
error: building of '/nix/store/w6y2ncrffs960gmvw1n2cwr6ww2yln3v-gcc-12.3.0.drv!info,lib,man,out' from .drv file timed out after 3600 seconds
```

https://logs.ofborg.org/?key=nixos/nixpkgs.242108&attempt_id=244a3954-24f5-4421-848d-68f381a111aa
