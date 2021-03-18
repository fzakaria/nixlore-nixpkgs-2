From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handlr: init at 0.5.0
Date: Thu, 18 Mar 2021 22:39:53 +0000
Message-ID: <116790.rc597289496@nixpkgs.nixlore.dev>
In-Reply-To: <116790.patch.272e287c7eed@nixpkgs.nixlore.dev>
References: <116790@nixpkgs.nixlore.dev> <116790.patch.272e287c7eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116790#discussion_r597289496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/handlr/default.nix b/pkgs/tools/misc/handlr/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1f4gmlqzgw1r8n0w9dr9lpsn94f2hlnak9bbq5xgf6jwgc9mwqzg";
> +  };
> +
> +  cargoSha256 = "16d4dywwkgvvxw6ninrx87rqhx0whdq3yy01m27qjy4gz6z6ad8p";
> +
> +  doCheck = false;

Please add a comment why you disabled tests.
