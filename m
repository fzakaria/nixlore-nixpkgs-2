From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydateinfer: init at 0.3.0
Date: Wed, 20 Sep 2023 11:21:28 +0000
Message-ID: <255506.rc1331482276@nixpkgs.nixlore.dev>
In-Reply-To: <255506.patch.9ed019d23558@nixpkgs.nixlore.dev>
References: <255506@nixpkgs.nixlore.dev> <255506.patch.9ed019d23558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255506#discussion_r1331482276
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydateinfer/default.nix b/pkgs/development/python-modules/pydateinfer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    argparse
> +  ];
> +  pythonImportsCheck = [ "dateinfer" ];
> +
> +  meta = with lib; {
> +    description = "Infers date format from examples";
> +    homepage = "https://pypi.org/project/pydateinfer/";
> +    license = licenses.asl20;

Is there a changelog in the source repo by any chance ?
