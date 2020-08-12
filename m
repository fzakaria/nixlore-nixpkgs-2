From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: add 0.12, multi-version support
Date: Wed, 12 Aug 2020 21:27:09 +0000
Message-ID: <93197.rc469556766@nixpkgs.nixlore.dev>
In-Reply-To: <93197.rc459951120@nixpkgs.nixlore.dev>
References: <93197@nixpkgs.nixlore.dev> <93197.rc459951120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93197#discussion_r469556766
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/0.12.nix b/pkgs/applications/networking/cluster/nomad/0.12.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:

kind of, but the `versionMap` kind of deviates from what I was thinking. I was thinking of something closer to boost:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/boost/generic.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/boost/1.70.nix

Although boost is very complicated, and this is probably more scaffolding than what's needed for nomad.

Ultimately, the generic expression shouldn't be aware of any versions. Probably the best way for me to explain it.

@danieldk 's example code above is pretty much what I was looking for
