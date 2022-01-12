From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyyaml: init at 5.4.1.1
Date: Wed, 12 Jan 2022 12:39:49 +0000
Message-ID: <154755.rc783037111@nixpkgs.nixlore.dev>
In-Reply-To: <154755.patch.0893e3281fa6@nixpkgs.nixlore.dev>
References: <154755@nixpkgs.nixlore.dev> <154755.patch.0893e3281fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154755#discussion_r783037111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml/5.nix b/pkgs/development/python-modules/pyyaml/5.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  pythonImportsCheck = [ "yaml" ];
> +
> +  meta = with lib; {
> +    description = "The next generation YAML parser and emitter for Python";
> +    homepage = "https://github.com/yaml/pyyaml";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dotlambda ];

Please do not add other people as maintainer.
