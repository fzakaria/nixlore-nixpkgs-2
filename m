From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Fri, 29 Jan 2021 00:51:12 +0000
Message-ID: <109482.rc566507234@nixpkgs.nixlore.dev>
In-Reply-To: <109482.rc562442403@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev> <109482.rc562442403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#discussion_r566507234
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkheader/default.nix b/pkgs/development/python-modules/linkheader/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  # Project has no tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "link_header" ];
> +
> +  meta = with lib; {
> +    description = "Python module to handle link headers according to RFC 5988";
> +    homepage = "https://pypi.org/project/LinkHeader";

All `extras_require` were removed.
