From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CSGO and other 3d games broken in Steam by commit ...
Date: Sat, 11 Jul 2020 17:53:09 +0000
Message-ID: <90229.c657103109@nixpkgs.nixlore.dev>
In-Reply-To: <90229@nixpkgs.nixlore.dev>
References: <90229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90229#issuecomment-657103109
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although building steam from @euank's repo works perfectly. For some reason, steam is still broken for me on nixos-unstable. My `configuration.nix` looks something like this:
```
environment.systemPackages = [ pkgs.steam ];
```

Output from `nix-info`:
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.7, channels(julius): "", channels(root): "nixos-20.09pre234194.8d05772134f", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
