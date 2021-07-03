From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: init at 1.0.0
Date: Sat, 03 Jul 2021 17:58:45 +0000
Message-ID: <128921.rc663391955@nixpkgs.nixlore.dev>
In-Reply-To: <128921.rc663262932@nixpkgs.nixlore.dev>
References: <128921@nixpkgs.nixlore.dev> <128921.rc663262932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128921#discussion_r663391955
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "1la1ml91jvqc1zakbqfpayjbs67pi3i18bsgz3mf11rxgphd3fpk";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ click ];
> +  checkInputs = with python3Packages; [ flake8 mypy pylint ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /bin/bash "$(command -v bash)"

thx
