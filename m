From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot fails with USB storage devices attached (Buffer Too Small)
Date: Sat, 24 Jun 2023 15:36:46 +0000
Message-ID: <171625.c1605589559@nixpkgs.nixlore.dev>
In-Reply-To: <171625@nixpkgs.nixlore.dev>
References: <171625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171625#issuecomment-1605589559
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this on 23.05 with stable kernel. 
This machine has an Nvidia GTX 1080 with stable drivers.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.20230622.ecb441f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
```

This is especially annoying since my USB hub is flaky at boot, making what device is connected or not a dice roll.
