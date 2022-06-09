From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apc-temp-fetch: init at 0.0.1
Date: Thu, 09 Jun 2022 18:38:22 +0000
Message-ID: <166409.rc893842051@nixpkgs.nixlore.dev>
In-Reply-To: <166409@nixpkgs.nixlore.dev>
References: <166409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166409#discussion_r893842051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apc-temp-fetch/default.nix b/pkgs/development/python-modules/apc-temp-fetch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pname = "APC-Temp-fetch";
> +    inherit version;
> +    hash = "sha256-2hNrTrYQadNJWzj7/dDou+a6uI+Ksyrbru9rBqIHXaM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];

I don't tink we need this.
