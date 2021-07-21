From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwltool: init at 3.1.20210628163208
Date: Wed, 21 Jul 2021 23:34:03 +0000
Message-ID: <130903.rc674411504@nixpkgs.nixlore.dev>
In-Reply-To: <130903.patch.088aee7bf0c0@nixpkgs.nixlore.dev>
References: <130903@nixpkgs.nixlore.dev> <130903.patch.088aee7bf0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130903#discussion_r674411504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bagit/default.nix b/pkgs/development/python-modules/bagit/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "37df1330d2e8640c8dee8ab6d0073ac701f0614d25f5252f9e05263409cee60c";
> +  };
> +
> +  buildInputs = [ setuptools-scm ];
> +
> +  doCheck = false; # tests are missing on Pypi

Can we fetch from github instead?
