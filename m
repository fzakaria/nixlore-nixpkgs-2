From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:20:04 +0000
Message-ID: <147036.rc757457309@nixpkgs.nixlore.dev>
In-Reply-To: <147036@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757457309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-result/default.nix b/pkgs/development/python-modules/python-result/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-vWSUNfv0V94y5elB1j14fCEZOxJtSMhIRY3doWg96YA=";
> +  };
> +
> +  pythonImportsCheck = [ "result" ];
> +

The package has tests we can run in addition to the import check.
