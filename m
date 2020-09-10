From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Thu, 10 Sep 2020 08:10:28 +0000
Message-ID: <97517.rc486148520@nixpkgs.nixlore.dev>
In-Reply-To: <97517.rc486017259@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev> <97517.rc486017259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#discussion_r486148520
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sqlalchemy
> +    mock
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.sqlalchemy.org/";
> +    description = "A Python SQL toolkit and Object Relational Mapper";
> +    license = licenses.mit;

Sure, myself. I also updated the whole meta attribute as this one was of a copy paste.
