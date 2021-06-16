From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:42:06 +0000
Message-ID: <127000.rc652864456@nixpkgs.nixlore.dev>
In-Reply-To: <127000.r685409624@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.r685409624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652864456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youtube_search/default.nix b/pkgs/development/python-modules/youtube_search/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "886fe1b16c829215ee0984b6859f874b4a30d875";
> +    sha256 = "sha256-3ECJ6iHNzx5PLgpTFraFzAYbKnyMYRf/iJ0zajU+hlo=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = false;

Why did you disable tests? Please add a comment.

Also pythonImportsCheck missing.
