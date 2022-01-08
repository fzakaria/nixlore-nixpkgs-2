From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 21:05:18 +0000
Message-ID: <154026.rc780708662@nixpkgs.nixlore.dev>
In-Reply-To: <154026.patch.c70776829a37@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.patch.c70776829a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780708662
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -33,6 +34,7 @@ buildPythonPackage rec {
>      osqp
>      scipy
>      scs
> +    cylp

Nitpick, but ``cylp`` should be in this list in alphabetical order (and in the arguments list)
