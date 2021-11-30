From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Tue, 30 Nov 2021 16:50:21 +0000
Message-ID: <147036.rc759473501@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757457309@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757457309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r759473501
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

Those lines https://github.com/rustedpy/result/blob/master/pyproject.toml#L37-L42 need to be dropped.
