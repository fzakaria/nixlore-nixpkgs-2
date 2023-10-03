From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mindsdb-evaluator: init at 0.0.11
Date: Tue, 03 Oct 2023 05:30:39 +0000
Message-ID: <258630.rc1343515775@nixpkgs.nixlore.dev>
In-Reply-To: <258630.rc1343245109@nixpkgs.nixlore.dev>
References: <258630@nixpkgs.nixlore.dev> <258630.rc1343245109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258630#discussion_r1343515775
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mindsdb-evaluator/default.nix b/pkgs/development/python-modules/mindsdb-evaluator/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    type-infer
> +  ];
> +
> +  pythonImportsCheck = [ "mindsdb_evaluator" ];
> +
> +  meta = with lib; {
> +    description = "Model evaluation for Machine Learning pipelines";
> +    homepage = "https://pypi.org/project/mindsdb-evaluator/";

Source code is available, but there are no release tags or branches, and PyPI tarball does not contain tests
