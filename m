From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Fri, 17 Dec 2021 11:27:22 +0000
Message-ID: <151049.rc771323619@nixpkgs.nixlore.dev>
In-Reply-To: <151049.patch.72ed5e84e9f6@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev> <151049.patch.72ed5e84e9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#discussion_r771323619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -208,15 +208,21 @@ EOF
>      done
>  
>      # Setup symlinks for blas / lapack

I think you can avoid the rebuild by adding a newline after this comment in the string. I think it should be possible to make this change without changing the string content here for `isLinux && enableShared`.
