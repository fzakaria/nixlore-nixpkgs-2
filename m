From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.25.0, pythonPackages.oelint-parser: init at 2.11.3
Date: Fri, 29 Sep 2023 10:19:32 +0000
Message-ID: <256990.rc1341182853@nixpkgs.nixlore.dev>
In-Reply-To: <256990.patch.b96541c710fe@nixpkgs.nixlore.dev>
References: <256990@nixpkgs.nixlore.dev> <256990.patch.b96541c710fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256990#discussion_r1341182853
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    oelint-parser
> +    urllib3
> +  ];
> +
> +  pythonRelaxDeps = [ "urllib3" ];
> +
> +  # Fail to run inside the code the build.
> +  doCheck = false;

Can we have a `pythonImportCheck` here?
