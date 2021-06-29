From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfronius: init at 0.5.2
Date: Tue, 29 Jun 2021 09:50:00 +0000
Message-ID: <128552.rc660458968@nixpkgs.nixlore.dev>
In-Reply-To: <128552.rc660154274@nixpkgs.nixlore.dev>
References: <128552@nixpkgs.nixlore.dev> <128552.rc660154274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128552#discussion_r660458968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfronius/default.nix b/pkgs/development/python-modules/pyfronius/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "077h6qh3c3dp6wdd64137m1lwp8v74k1qqi6l5cc0wgrsq8b0m1x";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ];
> +
> +  # Project has not published tests yet

Yes, there are tests which are not part of the source published on PyPI.

https://github.com/nielstron/pyfronius/issues/26
