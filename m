From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.automx2: init at 2022.01
Date: Sat, 16 Sep 2023 00:47:45 +0000
Message-ID: <255353.rc1327879069@nixpkgs.nixlore.dev>
In-Reply-To: <255353.rc1327866272@nixpkgs.nixlore.dev>
References: <255353@nixpkgs.nixlore.dev> <255353.rc1327866272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255353#discussion_r1327879069
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask
> +    flask-migrate
> +    ldap3
> +  ];
> +

Oh it seems to simply be that the PyPI distribution doesn't ship with any tests — 5 is the pytest code for ‘no tests found’.  I'll just enable `pythonImportsCheck`.  Let me know if you'd rather avoid PyPI in favour of getting the tests.
