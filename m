From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub-tmpauthenticator: init at 0.6
Date: Fri, 28 Aug 2020 19:45:28 +0000
Message-ID: <96475.rc479502430@nixpkgs.nixlore.dev>
In-Reply-To: <96475.patch.fe800168a27b@nixpkgs.nixlore.dev>
References: <96475@nixpkgs.nixlore.dev> <96475.patch.fe800168a27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96475#discussion_r479502430
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub-tmpauthenticator/default.nix b/pkgs/development/python-modules/jupyterhub-tmpauthenticator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "064x1ypxwx1l270ic97p8czbzb7swl9758v40k3w2gaqf9762f0l";
> +  };
> +
> +  propagatedBuildInputs = [ jupyterhub ];
> +
> +  doCheck = false;

please give a comment as to why they were disabled.

I'm assuming either network or difficult to test. Either way, should give a reason.
