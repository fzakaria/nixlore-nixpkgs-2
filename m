From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.APScheduler: drop Py2K support
Date: Fri, 19 Mar 2021 22:22:29 +0000
Message-ID: <116967.rc598003304@nixpkgs.nixlore.dev>
In-Reply-To: <116967.patch.12bcf91ec2a6@nixpkgs.nixlore.dev>
References: <116967@nixpkgs.nixlore.dev> <116967.patch.12bcf91ec2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116967#discussion_r598003304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/APScheduler/default.nix b/pkgs/development/python-modules/APScheduler/default.nix
> @@ -45,15 +44,15 @@ buildPythonPackage rec {
> [...]
>      tzlocal
>      funcsigs
>      setuptools
> -  ] ++ lib.optional (!isPy3k) futures;
> +  ];
>  
>    disabledTests = lib.optionals stdenv.isDarwin [
>      "test_submit_job"

Maybe you could add yourself as a maintainer?
