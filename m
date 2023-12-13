From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.conda-package-handling: init at 2.0.2
Date: Wed, 13 Dec 2023 13:21:47 +0000
Message-ID: <226930.rc1425348084@nixpkgs.nixlore.dev>
In-Reply-To: <226930.patch.27979cba4212@nixpkgs.nixlore.dev>
References: <226930@nixpkgs.nixlore.dev> <226930.patch.27979cba4212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226930#discussion_r1425348084
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-package-handling/default.nix b/pkgs/development/python-modules/conda-package-handling/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pythonImportsCheck = [ "conda_package_handling" ];
> +
> +  meta = with lib; {
> +    description = "Create and extract conda packages of various formats";
> +    homepage = "https://github.com/conda/conda-package-streaming";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ r-burns ];
> +  };

Please consider setting `meta.mainProgram`
