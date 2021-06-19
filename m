From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel modules vanished after updating to 21.05?
Date: Sat, 19 Jun 2021 03:15:14 +0000
Message-ID: <126967.c864347393@nixpkgs.nixlore.dev>
In-Reply-To: <126967@nixpkgs.nixlore.dev>
References: <126967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126967#issuecomment-864347393
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i cannot reproduce 
```
    kernelPackages = pkgs.linuxPackages_5_4;
    initrd.availableKernelModules = [ "crc32c" ];
```


 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.11pre295280.fa0326ce523 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523, nixos-hardware"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


your host os and channel are outdated, update them.
