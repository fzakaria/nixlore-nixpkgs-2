From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-dateutil: init at 2.8.9
Date: Fri, 11 Feb 2022 22:05:24 +0000
Message-ID: <159247.rc805036201@nixpkgs.nixlore.dev>
In-Reply-To: <159247.patch.c935155b8d1e@nixpkgs.nixlore.dev>
References: <159247@nixpkgs.nixlore.dev> <159247.patch.c935155b8d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159247#discussion_r805036201
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-dateutil/default.nix b/pkgs/development/python-modules/types-dateutil/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "2.8.9";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-kPlaa21Pq6NZKH8XosrlEczJ1KvImwGWm9rBGFgVwF0=";
> +  };
> +

There are no tests for the stubs. Can you please add `pythonImportsCheck`?
