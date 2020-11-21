From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyro-ppl: fix build, unmark as broken
Date: Sat, 21 Nov 2020 00:28:29 +0000
Message-ID: <104269.rc528037517@nixpkgs.nixlore.dev>
In-Reply-To: <104269.patch.a3f6055e411c@nixpkgs.nixlore.dev>
References: <104269@nixpkgs.nixlore.dev> <104269.patch.a3f6055e411c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104269#discussion_r528037517
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -33,7 +34,7 @@ buildPythonPackage rec {
>      description = "A Python library for probabilistic modeling and inference";
>      homepage = "http://pyro.ai";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ teh ];
> -    broken = true;
> +    platforms = lib.platforms.unix;

`buildPythonPackage` will add this for you
```suggestion
```
