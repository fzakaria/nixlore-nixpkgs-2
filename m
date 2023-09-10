From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.natasha: init at 1.6.0
Date: Sun, 10 Sep 2023 17:40:26 +0000
Message-ID: <253417.rc1320835178@nixpkgs.nixlore.dev>
In-Reply-To: <253417.rc1320725931@nixpkgs.nixlore.dev>
References: <253417@nixpkgs.nixlore.dev> <253417.rc1320725931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253417#discussion_r1320835178
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipymarkup/default.nix b/pkgs/development/python-modules/ipymarkup/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-P0v6EP1mKTIBr4SEp+a8tyO/LjPZpqoAiCZxr5yiaRE=";
> +  };
> +
> +  propagatedBuildInputs = [ intervaltree ];
> +  pythonImportCheck = [ "ipymarkup" ];

I've added this change into `ipymarkup` commit.
