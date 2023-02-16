From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Thu, 16 Feb 2023 20:08:35 +0000
Message-ID: <215176.rc1108974474@nixpkgs.nixlore.dev>
In-Reply-To: <215176.patch.3698eb68a7f6@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev> <215176.patch.3698eb68a7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#discussion_r1108974474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymorphy3/dicts-uk.nix b/pkgs/development/python-modules/pymorphy3/dicts-uk.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  pythonImportsCheck = [ "pymorphy3_dicts_uk" ];
> +
> +  meta = with lib; {
> +    description = "Ukrainian dictionaries for pymorphy3";
> +    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

We cannot add packages without a maintainer
