From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppy: 1.1.0 -> 1.2.0
Date: Wed, 23 Mar 2022 08:13:11 +0000
Message-ID: <164469.rc832970769@nixpkgs.nixlore.dev>
In-Reply-To: <164469.patch.698af35a8ec2@nixpkgs.nixlore.dev>
References: <164469@nixpkgs.nixlore.dev> <164469.patch.698af35a8ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164469#discussion_r832970769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppy/default.nix b/pkgs/development/python-modules/cppy/default.nix
> @@ -6,11 +6,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "4eda6f1952054a270f32dc11df7c5e24b259a09fddf7bfaa5f33df9fb4a29642";
> +    sha256 = "sha256-leiGLk+CbD8qa3tlgzOxYvgMvp+UOqDQp6ay74UK7/w=";
>    };
>  
>    # Headers-only library, no tests

Well, it has a pretty basic one https://github.com/nucleic/cppy/tree/main/tests and it should have a pythonImportsCheck.
