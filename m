From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Wed, 15 Jun 2022 13:58:48 +0000
Message-ID: <177669.rc898020154@nixpkgs.nixlore.dev>
In-Reply-To: <177669.rc897396907@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev> <177669.rc897396907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r898020154
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/archspec/default.nix b/pkgs/development/python-modules/archspec/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-ScigEpYNArveqi5tlqiA7LwsVs2RkjT+GChxhSy/ndw=";
> +    fetchSubmodules = true;

Done!
