From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 19:01:55 +0000
Message-ID: <154026.rc780699359@nixpkgs.nixlore.dev>
In-Reply-To: <154026.patch.c70776829a37@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.patch.c70776829a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780699359
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -33,6 +34,7 @@ buildPythonPackage rec {
>      osqp
>      scipy
>      scs
> +    cylp

Is this an implicit dependency?

The build is fine on master. Generally optional dependencies are not included, as it increases minimal closure size.
