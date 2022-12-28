From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-scim2: init at 0.17.3
Date: Wed, 28 Dec 2022 00:07:08 +0000
Message-ID: <207947.rc1057985372@nixpkgs.nixlore.dev>
In-Reply-To: <207947.patch.4c24f62648ae@nixpkgs.nixlore.dev>
References: <207947@nixpkgs.nixlore.dev> <207947.patch.4c24f62648ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207947#discussion_r1057985372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-filter-parser/default.nix b/pkgs/development/python-modules/scim2-filter-parser/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-cXHozE4RCSi/24Pl8KGXgdLYsh8x5ZBdkiQ8UGfyz1k=";
> +  };
> +
> +  buildInputs = [ sly ];
> +  pythonImportsCheck = [ "scim2_filter_parser" ];
> +  propagatedBuildInputs = [ sly ];
> +

What is with tests?
