From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 02 Feb 2021 15:07:56 +0000
Message-ID: <104003.rc568676607@nixpkgs.nixlore.dev>
In-Reply-To: <104003.patch.5db1ef1e5314@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.patch.5db1ef1e5314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r568676607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-nested-routers/default.nix b/pkgs/development/python-modules/drf-nested-routers/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0rizimr0sxzspc8gn1fd2z1bp62x0wkkr29vwr4nbcg96dik4slx";
> +  };
> +
> +  propagatedBuildInputs = [ django djangorestframework setuptools ];
> +
> +  # django.core.exceptions.ImproperlyConfigured: Requested setting REST_FRAMEWORK, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
> +  doCheck = false;

Execute the tests by running the command given here: https://github.com/alanjds/drf-nested-routers/blob/master/tox.ini#L13
