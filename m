From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faiss: init at 1.7.2
Date: Thu, 28 Jul 2022 20:38:07 +0000
Message-ID: <168197.rc932648055@nixpkgs.nixlore.dev>
In-Reply-To: <168197.rc846874880@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev> <168197.rc846874880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197#discussion_r932648055
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/pytest-suite.nix b/pkgs/development/libraries/science/math/faiss/pytest-suite.nix
> @@ -0,0 +1,30 @@
> +{ lib

I'm also used this approach and put tests into a seperate file `tests.nix`to avoid infinite recursion, you can have a look here if you want  https://github.com/NixOS/nixpkgs/tree/80ec2d1ace7c133ce640a3ebc72130b6c211039f/pkgs/development/python-modules/doit
