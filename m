From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.asdf: 2.6.0 -> 2.7.0
Date: Tue, 04 Aug 2020 21:25:03 +0000
Message-ID: <93882.rc465339191@nixpkgs.nixlore.dev>
In-Reply-To: <93882.rc465336433@nixpkgs.nixlore.dev>
References: <93882@nixpkgs.nixlore.dev> <93882.rc465336433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93882#discussion_r465339191
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asdf/default.nix b/pkgs/development/python-modules/asdf/default.nix
> @@ -15,17 +15,17 @@
> [...]
> -    sha256 = "1ym9mmxjpnnlinly1rxfqj9rlyl2fv7dxc81f30n1b8n9pwc6jb5";
> +    sha256 = "1l0miw9py311sgz0yr010b0mrznlmy6lb25ikrv3nrnv34gp8zb8";
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.cfg \
> -      --replace "semantic_version>=2.3.1,<=2.6.0" "semantic_version>=2.3.1" \
> +      --replace "semantic_version>=2.3.1,<=2.7.0" "semantic_version>=2.3.1" \

this bug is tracked here https://github.com/ryantm/nixpkgs-update/issues/85
