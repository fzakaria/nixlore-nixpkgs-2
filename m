From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade pudb
Date: Tue, 20 Jul 2021 20:34:14 +0000
Message-ID: <130842.rc673472881@nixpkgs.nixlore.dev>
In-Reply-To: <130842.patch.f248a988baa3@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev> <130842.patch.f248a988baa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842#discussion_r673472881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -1,17 +1,19 @@
> [...]
> +  version = "0.18.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-klUKQEutiv7YgaE37JpGH+1J7KZhQUvkUFkylhTtBwc=";
>    };
>  
>    checkInputs = [ pytest glibcLocales tox pytestcov ];

Can we switch to pytestCheckHook and remove pytest-cov?

Also I am going to rename pytestcov to pytest-cov.
