From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sun, 26 Mar 2023 11:48:25 +0000
Message-ID: <217883.c1484072069@nixpkgs.nixlore.dev>
In-Reply-To: <217883@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#issuecomment-1484072069
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's just me/my procrastination on switching to flakes, but I cannot rebuild my system with bf1785d0a91 in.

```
error: attempt to call something which is not a function but a set

       at /home/systems/nixpkgs/nixos/modules/hardware/opengl.nix:102:23:

          101|         '';
          102|         apply = mesa: mesa.drivers or throw "`mesa` package must have a `drivers` output.";
             |                       ^
          103|       };
```
