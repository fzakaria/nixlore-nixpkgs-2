From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: add 0.12, multi-version support
Date: Tue, 28 Jul 2020 23:18:12 +0000
Message-ID: <93197.rc461947110@nixpkgs.nixlore.dev>
In-Reply-To: <93197.rc459951120@nixpkgs.nixlore.dev>
References: <93197@nixpkgs.nixlore.dev> <93197.rc459951120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93197#discussion_r461947110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/0.12.nix b/pkgs/applications/networking/cluster/nomad/0.12.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:

I would freeze the 0.11 and have the `generic.nix` use `buildGoModule` instead of `buildGoPackage`.
