From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openshift: init at 0.12.0
Date: Sun, 25 Apr 2021 12:06:33 +0000
Message-ID: <119960.rc619805093@nixpkgs.nixlore.dev>
In-Reply-To: <119960.patch.b929d94a7521@nixpkgs.nixlore.dev>
References: <119960@nixpkgs.nixlore.dev> <119960.patch.b929d94a7521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119960#discussion_r619805093
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-string-utils/default.nix b/pkgs/development/python-modules/python-string-utils/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-3PkGCwPwdkfApgNAjciwP4B/O1SgXG4Z6xRGAlb6wMs=";
> +  };
> +
> +  checkInputs = [ pytest ];

Hmm, if you're not running the tests, you shouldn't need pytest here.
