From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Sat, 03 Dec 2022 03:06:07 +0000
Message-ID: <203989.rc1038670141@nixpkgs.nixlore.dev>
In-Reply-To: <203989.rc1037550874@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.rc1037550874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1038670141
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -16,6 +17,13 @@ let
>      rev = "3df8ae563a626ff7ae0683643092f0c3bc2481e5";
>      hash = "sha256:0rh9qp1bdm9aa77l0kn9n4jdy08gl6l7898lncskxiq9id6xvyb8";
>    };
> +  replxx-submodule = fetchFromGitHub {

Hm, I haven't had a look yet. Maybe it is unreasonably hard and we should just stick with vendoring in the submodule for now. I'm just a bit concerned that we never end up fixing it (which would be a shame since splitting it up improves correctness & speeds up compilation).
