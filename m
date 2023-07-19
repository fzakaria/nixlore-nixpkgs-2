From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 19 Jul 2023 11:56:52 +0000
Message-ID: <240329.rc1267967804@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1267597093@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1267597093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1267967804
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anitopy/default.nix b/pkgs/development/python-modules/anitopy/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "anitopy";
> +  version = "2.1.1";
> +  src = fetchFromGitHub {
> +    owner = "igorcmoura";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    hash = "sha256-xXEf7AJKg7grDmkKfFuC4Fk6QYFJtezClyfA3vq8TfQ=";
> +  };

and with the format attribute I mean something like `format = "setuptools";`

sorry that wasn't too clear.
