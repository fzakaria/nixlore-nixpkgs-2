From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Mon, 18 Jan 2021 11:28:29 +0000
Message-ID: <106696.rc559499717@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.10a0ffaf22f1@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.10a0ffaf22f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r559499717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = false;  # no tests either in pypi or GitHub repo
> +
> +  meta = with lib; {
> +    description = "Python NVD3 - Chart Library for d3.js";
> +    homepage = "https://python-nvd3.readthedocs.io/en/latest/";
> +    changelog = "https://github.com/areski/python-nvd3/blob/develop/CHANGELOG.rst";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

same
