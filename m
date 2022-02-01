From: "brocaar" <brocaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Balena Etcher is broken
Date: Tue, 01 Feb 2022 08:39:43 +0000
Message-ID: <153537.c1026596332@nixpkgs.nixlore.dev>
In-Reply-To: <153537@nixpkgs.nixlore.dev>
References: <153537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153537#issuecomment-1026596332
X-GitHub-Login: brocaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the same issue using NixOS 21.11:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
