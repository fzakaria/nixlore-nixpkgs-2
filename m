From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:42:41 +0000
Message-ID: <127000.rc652864841@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.a1e75a9ab494@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.a1e75a9ab494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652864841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydes/default.nix b/pkgs/development/python-modules/pydes/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "twhiteman";
> +    repo = "pyDes";
> +    rev = "e988a5ffc9abb8010fc75dba54904d1c5dbe83db";
> +    sha256 = "0sic8wbyk5azb4d4m6zbc96lfqcw8s2pzcv9nric5yqc751613ww";
> +  };
> +

checkInputs and pythonImportsChecks?
