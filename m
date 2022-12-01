From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Thu, 01 Dec 2022 20:53:07 +0000
Message-ID: <203989.rc1037550874@nixpkgs.nixlore.dev>
In-Reply-To: <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1037550874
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

I think we should package this as a separate library because it is. This means of course that we need to patch CBQN's build system likely. Another tricky bit is of course that dzaima's replxx is the fork of the base replxx library.
