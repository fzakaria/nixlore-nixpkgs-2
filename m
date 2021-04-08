From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Thu, 08 Apr 2021 17:46:38 +0000
Message-ID: <118444.rc609949736@nixpkgs.nixlore.dev>
In-Reply-To: <118444.rc606758394@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev> <118444.rc606758394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#discussion_r609949736
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-uHN3nplQOMuBeQIxAocCVqwnmJUQZL67+iXLhQ7onps=";
> +  };
> +
> +  buildInputs = [ ];
> +
> +  propagatedBuildInputs = [ git openssl ];

Done
