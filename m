From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Sat, 21 Nov 2020 01:15:57 +0000
Message-ID: <104439.rc528046511@nixpkgs.nixlore.dev>
In-Reply-To: <104439.rc528043757@nixpkgs.nixlore.dev>
References: <104439@nixpkgs.nixlore.dev> <104439.rc528043757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104439#discussion_r528046511
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0yc0cxxkfr35kd959wsagxfhy6ikbix71rp9x0rmn858fxa4vapw";
> +  };
> +
> +  nativeBuildInputs = [ postgresql ];
> +  propagatedBuildInputs = [ six cffi ];
> +
> +  doCheck = false;

Found a fork that seems maintained and has tests that at least run. Trying that for now.

They do, however, fail because they require a postgres database running to test against. What do I do?
