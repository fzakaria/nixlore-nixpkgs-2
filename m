From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:51:04 +0000
Message-ID: <177735.rc899962914@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899962914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "3.16.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Ht/UkpPM67zin52mCcQH8weu4kCreZq0IBAxNBrnjA8=";
> +  };
> +
> +  propagatedBuildInputs = [

Please cleanly split into nativeBuildInputs and checkInputs.
