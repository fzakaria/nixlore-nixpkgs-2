From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-scim2: init at 0.17.3
Date: Sun, 01 Jan 2023 12:57:03 +0000
Message-ID: <207947.rc1059749026@nixpkgs.nixlore.dev>
In-Reply-To: <207947.rc1059748650@nixpkgs.nixlore.dev>
References: <207947@nixpkgs.nixlore.dev> <207947.rc1059748650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207947#discussion_r1059749026
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-filter-parser/default.nix b/pkgs/development/python-modules/scim2-filter-parser/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "scim2_filter_parser"
> +  ];
> +
> +  checkInputs = [
> +    unittestCheckHook
> +  ];

I believe that there are tests... When I put `tox` in the checkInputs, it ran tests.
