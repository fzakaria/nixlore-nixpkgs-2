From: "arthus701" <arthus701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 25 Nov 2020 10:27:08 +0000
Message-ID: <102151.rc530264885@nixpkgs.nixlore.dev>
In-Reply-To: <102151.rc530046492@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.rc530046492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r530264885
X-GitHub-Login: arthus701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1b1l8kpsw7qbxykcd0zl7gizvb36ij2fpxj4r937r6b56v2paz12";
> +  };
> +
> +  checkInputs = [ hypothesis pytestpep8 pytest pytestrunner line_profiler ];
> +  buildInputs = [ pytestrunner ];

Yeah, I tried to build it without pytestrunner, but it appears it is necessary...
