From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Fri, 22 Jan 2021 07:44:49 +0000
Message-ID: <109482.rc562442403@nixpkgs.nixlore.dev>
In-Reply-To: <109482.r574015325@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev> <109482.r574015325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#discussion_r562442403
X-GitHub-Login: jonringer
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

This hasn't had an update for 5 year... and the upstream source no longer exists... I'm not sure it's a great candidate for nixpkgs inclusion.
