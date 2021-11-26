From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opendrop: init at 0.13.0
Date: Fri, 26 Nov 2021 13:24:42 +0000
Message-ID: <147127.rc757495015@nixpkgs.nixlore.dev>
In-Reply-To: <147127.rc757454393@nixpkgs.nixlore.dev>
References: <147127@nixpkgs.nixlore.dev> <147127.rc757454393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147127#discussion_r757495015
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fleep/default.nix b/pkgs/development/python-modules/fleep/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-yPYrJY7lNk1/bB7R8/J46ZAg/D8KYKJK0eEIRuMdEEw=";
> +  };
> +
> +  pythonImportsCheck = [ "fleep" ];
> +

Yes, the Pypi package does not include them, so I had to fetch it from Github instead and patch the paths on the tests. Now it is verifying them.
