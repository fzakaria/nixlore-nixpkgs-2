From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS does not boot with WQHD (1440p) displays in default configuration on amdgpu
Date: Mon, 09 Jan 2023 18:11:10 +0000
Message-ID: <154132.c1376044566@nixpkgs.nixlore.dev>
In-Reply-To: <154132@nixpkgs.nixlore.dev>
References: <154132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154132#issuecomment-1376044566
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a 1440p (144Hz) monitor just fine, with both HDMI and DisplayPort. (Tested on iGPU of Ryzen 5600G, and AMD RX 6700XT)
Using the default configuration (`nixos-generate-config`):
```nix
  boot.kernelModules = [ "kvm-amd" ];
```

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3-zen1, NixOS, 23.05 (Stoat), 23.05.20230108.0c9aadc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
