From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.siuba: init at 0.4.2
Date: Thu, 12 Jan 2023 16:02:33 +0000
Message-ID: <210154.c1380616641@nixpkgs.nixlore.dev>
In-Reply-To: <210154@nixpkgs.nixlore.dev>
References: <210154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210154#issuecomment-1380616641
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a pythonImportsCheck below.

On Thursday, 12 January 2023, Chris Hammill ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/siuba/default.nix
> <https://github.com/NixOS/nixpkgs/pull/210154#discussion_r1068183760>:
>
> > +    pandas
> +    psycopg2
> +    pymysql
> +    python-dateutil
> +    pytz
> +    pyyaml
> +    six
> +    sqlalchemy
> +  ];
> +
> +  checkInputs = [
> +    hypothesis
> +    pytestCheckHook
> +  ];
> +  doCheck = false;
> +  # requires running mysql and postgres instances; see docker-compose.yml
>
> That sounds reasonable (skipping the check entirely I mean), maybe
> consider adding a pythonImportsCheck just to ensure the module can be
> loaded.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/210154#discussion_r1068183760>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABICNB7N6RO3LHKJQ4JLVTWSAHVJANCNFSM6AAAAAATXTOCYA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
