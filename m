From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:49:14 +0000
Message-ID: <154764.rc783926754@nixpkgs.nixlore.dev>
In-Reply-To: <154764.r851662817@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.r851662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783926754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "YGZfMcLGEokdto/4Aek+06CIHGyOw0arxk0qmSP1YuE=";
> +  };
> +
> +  # depends on pytest-pep8 which is abandoned, not going to bother
> +  doCheck = false;

Please remove pytest-pep8 and run pytest.
