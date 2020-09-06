From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove dependency to utillinuxMinimal
Date: Sun, 06 Sep 2020 17:53:57 +0000
Message-ID: <97294.c687855046@nixpkgs.nixlore.dev>
In-Reply-To: <97294@nixpkgs.nixlore.dev>
References: <97294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97294#issuecomment-687855046
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Can you provide build logs?

I cherry-picked this patch commit to current master a5121f73e3f89556d33e7b1fc9c6d70673b20458 and ran `nix build -f . linux_5_4 -L` on it. (Check [this branch](https://github.com/oxalica/nixpkgs/tree/test/linux-no-utillinux-master)) 
But it is built successfully for me. :thinking: 
Note that the drv path is `/nix/store/i0w2ilazzg6s47kpxn65h1k086wim68h-linux-5.4.62.drv`, which differs from yours.

My system info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09.git.3554c9be595 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - channels(oxa): `"home-manager, mozilla"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Overlays: only [nixpkgs-mozilla](https://github.com/mozilla/nixpkgs-mozilla)
