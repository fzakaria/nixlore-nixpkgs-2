From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Thu, 18 May 2023 17:22:39 +0000
Message-ID: <231118.rc1198083238@nixpkgs.nixlore.dev>
In-Reply-To: <231118.rc1197703757@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.rc1197703757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1198083238
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeCheckInputs = [ python ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py test
> +  '';
> +
> +  meta = with lib; {
> +    description = "apricot implements submodular optimization for the purpose of selecting subsets of massive data sets to train machine learning models quickly.";

There is no changelog for the current version that I can find. The only one available on github is 0.5.0. Pypi also seems to show no changelog.
