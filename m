From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Mon, 31 Oct 2022 05:53:53 +0000
Message-ID: <194345.c1296575019@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1296575019
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've taken a stab at documentation. 

I'm having a little trouble adding a NixOS test, because the VM environment seems not to having a working `NIX_PATH` with `nixpkgs`. I've found that `NIX_PATH` equals `NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels`.

However, I'm finding that `/nix/var/nix/profiles/per-user/root` is an empty directory. Do you happen to know if there's some test setup I'm missing @roberth ?
