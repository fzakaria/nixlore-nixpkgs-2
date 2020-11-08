From: "MajesticMullet" <MajesticMullet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.swagger-ui-py: init at 0.3.0
Date: Sun, 08 Nov 2020 22:22:09 +0000
Message-ID: <102996.rc519485420@nixpkgs.nixlore.dev>
In-Reply-To: <102996.rc518776484@nixpkgs.nixlore.dev>
References: <102996@nixpkgs.nixlore.dev> <102996.rc518776484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102996#discussion_r519485420
X-GitHub-Login: MajesticMullet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-py/default.nix b/pkgs/development/python-modules/swagger-ui-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    jinja2
> +    pyyaml
> +  ];
> +
> +  meta = with lib; {
> +      description = "Swagger UI for Python web framework, such as Tornado, Flask, Quart, aiohttp, Sanic and Falcon.";

Changed and noted.
