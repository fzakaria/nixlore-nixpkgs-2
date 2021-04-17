From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 17:26:31 +0000
Message-ID: <119719.rc615280718@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.48934ca5c14c@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.48934ca5c14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615280718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-statici18n/default.nix b/pkgs/development/python-modules/django-statici18n/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  version = "2.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0cqwfirzjbanibq3mfz9lcwqnc8655zpysf9hk9g3lbwj2m478sp";
> +  };
> +
> +  propagatedBuildInputs = [ django django_appconf ];

Missing checkPhase and pythonImportsCheck.
