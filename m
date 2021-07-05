From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:17:43 +0000
Message-ID: <128986.rc664142179@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.b09d6bc10981@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.b09d6bc10981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664142179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "YGZfMcLGEokdto/4Aek+06CIHGyOw0arxk0qmSP1YuE=";
> +  };
> +
> +  # depends on pytest-pep8 which is abandoned, not going to bother

Are there integration or just liting tests? pythonImportsCheck?
