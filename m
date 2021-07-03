From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.datasette-template-sql: init at 1.0.2
Date: Sat, 03 Jul 2021 14:26:38 +0000
Message-ID: <129072.rc663371025@nixpkgs.nixlore.dev>
In-Reply-To: <129072.rc663345177@nixpkgs.nixlore.dev>
References: <129072@nixpkgs.nixlore.dev> <129072.rc663345177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129072#discussion_r663371025
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasette/template-sql.nix b/pkgs/development/python-modules/datasette/template-sql.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1ag5f62y445jscxnklcfd84pjinkknmrpk1kmm2j121p7484hrsn";
> +  };
> +
> +  propagatedBuildInputs = [ datasette ];
> +
> +  checkInputs = [ pytest pytest-asyncio sqlite-utils ];

Done, thanks.
