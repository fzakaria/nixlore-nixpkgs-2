From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio can't run emulators
Date: Sat, 11 Feb 2023 19:59:14 +0000
Message-ID: <214817.c1426865085@nixpkgs.nixlore.dev>
In-Reply-To: <214817@nixpkgs.nixlore.dev>
References: <214817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214817#issuecomment-1426865085
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yswtrue can you provide your configuration ?  otherwise I would suggest remove most of things from your configuration,.

something basic like this 
```
environment.systemPackages = with pkgs; [ android-studio ] ;
```

works for me,  as in, I can run emulator
```
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 23.05 (Stoat), 23.05.20230210.9943fcc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
