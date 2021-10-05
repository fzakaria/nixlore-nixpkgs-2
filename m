From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Tue, 05 Oct 2021 20:36:29 +0000
Message-ID: <139316.rc722665023@nixpkgs.nixlore.dev>
In-Reply-To: <139316.r771959469@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.r771959469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r722665023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zest_releaser/default.nix b/pkgs/development/python-modules/zest_releaser/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    zope_testrunner
> +  ];
> +
> +  pythonImportsCheck = [ "zest.releaser" ];
> +
> +  meta = with lib; {
> +    description = "A collection of command-line programs to help automating the task of releasing a Python project";
> +    downloadPage = "https://pypi.org/project/zest.releaser/";

You don't need to set it, it is optional and mostly used for proprietary packages but if you already set it we can keep it.
