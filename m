From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 03:40:05 +0000
Message-ID: <207115.rc1055057971@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054889016@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054889016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055057971
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pki-core/default.nix b/pkgs/development/python-modules/pki-core/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  propagatedBuildInputs = [ requests six ];
> +
> +  unpackPhase = ''
> +    rpmextract $src
> +    tar -xf ${name}.tar.gz
> +    mv *.patch ${name}/
> +    mkdir ${name}/specs
> +    mv pki-core.spec ${name}/specs/

Removed pki-core entirely, as it is not in use.
