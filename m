From: "mentalblock" <mentalblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.borgmatic.enable does not enable borgmatic.timer
Date: Wed, 15 Mar 2023 16:53:44 +0000
Message-ID: <206928.c1470400066@nixpkgs.nixlore.dev>
In-Reply-To: <206928@nixpkgs.nixlore.dev>
References: <206928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206928#issuecomment-1470400066
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that I have recently ran into this problem.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.18, NixOS, 23.05 (Stoat), 23.05.git.5a1dc8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
