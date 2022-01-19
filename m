From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 19 Jan 2022 15:35:56 +0000
Message-ID: <140889.rc787874731@nixpkgs.nixlore.dev>
In-Reply-To: <140889@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r787874731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pari-jupyter/default.nix b/pkgs/development/python-modules/pari-jupyter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ readline pari ];
> +
> +  propagatedBuildInputs = [
> +    ipykernel
> +    cython
> +  ];
> +
> +  doCheck = false;

Please comment that the repo has no tests presumable and add a pythonImportsCheck.
