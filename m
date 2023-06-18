From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Sun, 18 Jun 2023 23:26:26 +0000
Message-ID: <237770.rc1233404909@nixpkgs.nixlore.dev>
In-Reply-To: <237770.patch.70ef85e77867@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.patch.70ef85e77867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1233404909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker-core/default.nix b/pkgs/development/python-modules/enochecker-core/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pythonImportsCheck = [
> +    "enochecker_core"
> +  ];
> +
> +  # no tests upstream
> +  doCheck = false;
> +
> +  src = fetchPypi {

src should be between disabled and pythonImportsCheck
