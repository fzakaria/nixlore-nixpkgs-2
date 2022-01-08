From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 19:52:27 +0000
Message-ID: <154026.rc780703210@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780699359@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780699359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780703210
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

meh, I guess this should only get used in domain specific  scenarios.  And the closure is already massive

```
$ nix path-info -Sh $(nix-build -A python3Packages.cvxpy)
/nix/store/ay0fkmz55x3327p8xnwgvra3qigd2rcm-python3.9-cvxpy-1.1.18	 406.4M
```
