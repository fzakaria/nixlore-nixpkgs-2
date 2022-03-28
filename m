From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pep257: rename to pydocstyle, python3Packages.pytest-pep257: abandoned by upstream
Date: Mon, 28 Mar 2022 12:02:19 +0000
Message-ID: <162222.rc836351866@nixpkgs.nixlore.dev>
In-Reply-To: <162222@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222#discussion_r836351866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep257/default.nix b/pkgs/development/python-modules/pep257/default.nix
> @@ -1,22 +1,50 @@
> [...]
> +  ];
>  
>    meta = with lib; {
> -    homepage = "https://github.com/GreenSteam/pep257/";
>      description = "Python docstring style checker";
> -    longDescription = "Static analysis tool for checking compliance with Python PEP 257.";
> +    longDescription = "Static analysis tool for checking compliance with Python PEP 257";
> +    homepage = "https://github.com/GreenSteam/pep257/";

This redirects to https://github.com/PyCQA/pydocstyle. Are the packages merged now? Can we drop this?
