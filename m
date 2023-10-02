From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mindsdb-evaluator: init at 0.0.11
Date: Mon, 02 Oct 2023 23:08:38 +0000
Message-ID: <258630.rc1343245109@nixpkgs.nixlore.dev>
In-Reply-To: <258630.patch.0bfabe33fe1d@nixpkgs.nixlore.dev>
References: <258630@nixpkgs.nixlore.dev> <258630.patch.0bfabe33fe1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258630#discussion_r1343245109
X-GitHub-Login: SuperSandro2000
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

There is no source code available and we don't have tests? :(
