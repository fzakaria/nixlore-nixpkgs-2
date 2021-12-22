From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Wed, 22 Dec 2021 10:02:19 +0000
Message-ID: <151049.rc773760136@nixpkgs.nixlore.dev>
In-Reply-To: <151049.rc771323619@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev> <151049.rc771323619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#discussion_r773760136
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -208,15 +208,21 @@ EOF
>      done
>  
>      # Setup symlinks for blas / lapack

Ah right, that would be really finicky to do with zero rebuilds.
