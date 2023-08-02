From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Wed, 02 Aug 2023 02:31:19 +0000
Message-ID: <246489.rc1281316154@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280524722@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280524722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1281316154
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    inherit api console database graph model pipeline-audio pipeline-image
> +      pipeline-text pipeline-train pipeline similarity workflow all;
> +  };
> +in
> +buildPythonPackage {
> +  pname = "txtai";
> +  inherit version;
> +  format = "setuptools";

I think she meant add a line to separate both.
