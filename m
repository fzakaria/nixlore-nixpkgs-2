From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-posthocs: init at 0.7.0
Date: Wed, 20 Sep 2023 21:02:09 +0000
Message-ID: <256345.rc1332179904@nixpkgs.nixlore.dev>
In-Reply-To: <256345.rc1332161475@nixpkgs.nixlore.dev>
References: <256345@nixpkgs.nixlore.dev> <256345.rc1332161475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256345#discussion_r1332179904
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-posthocs/default.nix b/pkgs/development/python-modules/scikit-posthocs/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +  pythonImportsCheck = [ "scikit_posthocs" ];
> +
> +  meta = with lib; {
> +    description = "Multiple Pairwise Comparisons (Post Hoc) Tests in Python";
> +    homepage = "https://github.com/maximtrp/scikit-posthocs";

fixed
