From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openems: init at unstable-2020-02-15
Date: Sat, 17 Oct 2020 17:00:22 +0000
Message-ID: <99880.rc506962598@nixpkgs.nixlore.dev>
In-Reply-To: <99880.rc506962391@nixpkgs.nixlore.dev>
References: <99880@nixpkgs.nixlore.dev> <99880.rc506962391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99880#discussion_r506962598
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openems/default.nix b/pkgs/development/python-modules/python-openems/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  setupPyBuildFlags = "-I${openems}/include -L${openems}/lib -R${openems}/lib";
> +  pythonImportsCheck = [ "openEMS" ];
> +
> +  meta = with lib; {
> +    description = "Python interface to OpenEMS";
> +    homepage = http://openems.de/index.php/Main_Page.html;

Done.
