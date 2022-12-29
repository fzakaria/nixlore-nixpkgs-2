From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-scim2: init at 0.17.3
Date: Thu, 29 Dec 2022 11:41:01 +0000
Message-ID: <207947.rc1058904029@nixpkgs.nixlore.dev>
In-Reply-To: <207947.rc1058888276@nixpkgs.nixlore.dev>
References: <207947@nixpkgs.nixlore.dev> <207947.rc1058888276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207947#discussion_r1058904029
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-scim2/default.nix b/pkgs/development/python-modules/django-scim2/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +  pythonRelaxDeps = [
> +    "django"
> +  ];
> +
> +  pythonImportsCheck = [ "django_scim" ];
> +
> +  checkInputs = [  mock tox ];

`unittestCheckHook` does not work, the tests all fail. `tox` did work. What should I do?
