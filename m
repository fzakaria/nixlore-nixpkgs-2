From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.hypercorn: init at 0.11.2
Date: Wed, 19 May 2021 17:14:54 +0000
Message-ID: <123697.rc635436855@nixpkgs.nixlore.dev>
In-Reply-To: <123697.patch.74ffe4030940@nixpkgs.nixlore.dev>
References: <123697@nixpkgs.nixlore.dev> <123697.patch.74ffe4030940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123697#discussion_r635436855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "hypercorn" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pgjones.gitlab.io/hypercorn/";
> +    description = "The ASGI web server inspired by Gunicorn";
> +    license = licenses.mit;

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
