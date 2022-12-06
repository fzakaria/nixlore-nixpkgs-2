From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Tue, 06 Dec 2022 13:26:08 +0000
Message-ID: <203989.rc1040971155@nixpkgs.nixlore.dev>
In-Reply-To: <203989.rc1037550874@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.rc1037550874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1040971155
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -16,6 +17,13 @@ let
>      rev = "3df8ae563a626ff7ae0683643092f0c3bc2481e5";
>      hash = "sha256:0rh9qp1bdm9aa77l0kn9n4jdy08gl6l7898lncskxiq9id6xvyb8";
>    };
> +  replxx-submodule = fetchFromGitHub {

Ok, then I converted this draft to a PR with tiny changes.
(But this request isn't so important now. I made a flake ^^)
