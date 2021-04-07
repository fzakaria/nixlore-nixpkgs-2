From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-cash: 4.2.0 -> 4.2.4 and fix build
Date: Wed, 07 Apr 2021 13:53:50 +0000
Message-ID: <118723.rc608676159@nixpkgs.nixlore.dev>
In-Reply-To: <118723.patch.a81bd15fcf1b@nixpkgs.nixlore.dev>
References: <118723@nixpkgs.nixlore.dev> <118723.patch.a81bd15fcf1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118723#discussion_r608676159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pathvalidate/default.nix b/pkgs/development/python-modules/pathvalidate/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-PJvZTH7CPpz7IR/741audfl51sCZosdF7pSQ9STzJGg=";
> +  };
> +
> +  disabled = pythonOlder "3.5";
> +
> +  # Tests require pytest-discord and pytest-md-report.

Can we package them instead of not testing this package?
