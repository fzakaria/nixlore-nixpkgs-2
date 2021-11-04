From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 04 Nov 2021 09:54:40 +0000
Message-ID: <144253.rc742683313@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc742069051@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc742069051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r742683313
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, cmake

This was a very good solution. Using the setup.py build solved all the python problems.
