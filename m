From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota: unexpected error
Date: Wed, 15 Mar 2023 22:24:53 +0000
Message-ID: <221379.c1470925977@nixpkgs.nixlore.dev>
In-Reply-To: <221379@nixpkgs.nixlore.dev>
References: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379#issuecomment-1470925977
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm not able to reproduce this issue. This is my current system setup:
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05.20230312.5a1dc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
