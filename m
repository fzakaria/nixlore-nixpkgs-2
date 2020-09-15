From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Tue, 15 Sep 2020 05:50:24 +0000
Message-ID: <97517.rc488401564@nixpkgs.nixlore.dev>
In-Reply-To: <97517.rc488189134@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev> <97517.rc488189134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#discussion_r488401564
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sqlalchemy
> +    mock
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/crate/crate-python";
> +    description = "A Python client library for CrateDB";
> +    license = licenses.apsl20;

Thanks :). Fixed in crate's init commit.
