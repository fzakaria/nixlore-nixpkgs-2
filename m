From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonfield: init at 3.1.0
Date: Sun, 27 Dec 2020 15:29:51 +0000
Message-ID: <107536.rc549126329@nixpkgs.nixlore.dev>
In-Reply-To: <107536.rc548753568@nixpkgs.nixlore.dev>
References: <107536@nixpkgs.nixlore.dev> <107536.rc548753568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107536#discussion_r549126329
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonfield/default.nix b/pkgs/development/python-modules/jsonfield/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest pytest-django ];
> +
> +  checkPhase = ''
> +    PYTHONPATH="$(pwd):$PYTHONPATH" \
> +    DJANGO_SETTINGS_MODULE=tests.settings \
> +    pytest #tests/tests.py

I haven't figured out how, but I guess I'll better just not customize this phase.
