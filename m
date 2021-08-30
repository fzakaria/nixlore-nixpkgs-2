From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Mon, 30 Aug 2021 18:07:07 +0000
Message-ID: <136209.rc698697503@nixpkgs.nixlore.dev>
In-Reply-To: <136209.patch.e02b80996920@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev> <136209.patch.e02b80996920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209#discussion_r698697503
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ docutils ];
> +
> +  meta = with lib; {
> +    description = "Checks syntax of reStructuredText and code blocks nested within it";
> +    homepage = "https://github.com/myint/rstcheck";
> +    license = licenses.mit;

A maintainer is needed -> `maintainers = with maintainers; [ ];`
