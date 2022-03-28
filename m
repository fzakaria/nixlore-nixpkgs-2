From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:17:14 +0000
Message-ID: <165484.rc836363881@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.319165e4216b@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.319165e4216b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836363881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codepy/default.nix b/pkgs/development/python-modules/codepy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "2019.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "384f22c37fe987c0ca71951690c3c2fd14dacdeddbeb0fde4fd01cd84859c94e";
> +  };
> +
> +  buildInputs = [ pytools numpy appdirs six cgen ];

Those are also wrong. numpy is at least propagated and please check the others.
