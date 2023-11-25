From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive can't capture sound
Date: Sat, 25 Nov 2023 22:20:09 +0000
Message-ID: <148007.c1826431795@nixpkgs.nixlore.dev>
In-Reply-To: <148007@nixpkgs.nixlore.dev>
References: <148007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148007#issuecomment-1826431795
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patka-123 problem is not reproduce on new version and all works fine, thx

```
$ kdenlive --version
Could not detect package type, probably default? App dir is "/nix/store/x75gj08m5y6nw60jz56dhizmb5gcvx12-kdenlive-23.08.3/bin"
kdenlive 23.08.3

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11pre550515.e4ad989506ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
