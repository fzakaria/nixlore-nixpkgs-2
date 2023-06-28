From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 28 Jun 2023 13:54:00 +0000
Message-ID: <240329.rc1245249812@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1245172556@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1245172556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1245249812
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, poetry2nix, lib }:
> +poetry2nix.mkPoetryApplication rec {

Visit [nixos.org/manual/nixpkgs/unstable](https://nixos.org/manual/nixpkgs/unstable/) and search for

> buildPythonApplication function
