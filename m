From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.clickable: init at 7.4.0
Date: Wed, 15 Jun 2022 23:45:36 +0000
Message-ID: <177731.rc898562150@nixpkgs.nixlore.dev>
In-Reply-To: <177731.patch.0002389a4256@nixpkgs.nixlore.dev>
References: <177731@nixpkgs.nixlore.dev> <177731.patch.0002389a4256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177731#discussion_r898562150
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickable/default.nix b/pkgs/development/python-modules/clickable/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    requests
> +    cookiecutter
> +    argcomplete
> +    pyyaml
> +    jsonschema
> +  ];
> +
> +  doCheck = false;

Can we just add a comment on why the check fails and we don't want to do them ?
Just so for someone in case they wanted to enable them in the future.
