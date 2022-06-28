From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Tue, 28 Jun 2022 18:01:40 +0000
Message-ID: <177735.rc908791989@nixpkgs.nixlore.dev>
In-Reply-To: <177735.rc899962745@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.rc899962745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r908791989
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-Ht/UkpPM67zin52mCcQH8weu4kCreZq0IBAxNBrnjA8=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytest-runner
> +    sphinx
> +    setuptools_scm

If I put pytest-runner into checkInputs the build process fails because of a missing dependency
