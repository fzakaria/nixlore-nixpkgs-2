From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird is broken
Date: Wed, 24 Feb 2021 14:18:55 +0000
Message-ID: <114204.c785107302@nixpkgs.nixlore.dev>
In-Reply-To: <114204@nixpkgs.nixlore.dev>
References: <114204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114204#issuecomment-785107302
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is your nixpkgs revision? I checked that `thunderbird` is in cache and runs well on current master fbecdac147c149e96ba0d79f7926c62c1eb1cf65
The store path is: `/nix/store/19cg6svprdybca3vvkbjsfj89cli5i8k-thunderbird-78.7.1`

EDIT:
Oh I see `c7d0dbe` in the metadata you posted. But it also runs well on my environment. (Store path: `/nix/store/cg5hr1qkrnjkkw7x5sdfwbhxijpkcwh6-thunderbird-78.7.1`)

My system:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05.20210219.9816b99 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - channels(oxa): `"rust-overlay, home-manager, mozilla"`
 - nixpkgs: `/nix/store/n1w7sy6m8ngd3s6pcl6hq7k10fblf995-source`
