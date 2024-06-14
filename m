From: "yapvoonyee" <yapvoonyee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TandoorRecipes: failing to save images (to sql database)
Date: Fri, 14 Jun 2024 05:30:01 +0000
Message-ID: <200219.c2167239895@nixpkgs.nixlore.dev>
In-Reply-To: <200219@nixpkgs.nixlore.dev>
References: <200219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200219#issuecomment-2167239895
X-GitHub-Login: yapvoonyee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I did a fix to fix the images, which worked. But then when I tried to upload an image all the images broke.

$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux
copying path '/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.1135.9b5328b7f761`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
