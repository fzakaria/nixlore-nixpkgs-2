From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfronius: init at 0.5.2
Date: Tue, 29 Jun 2021 23:54:41 +0000
Message-ID: <128552.rc661037615@nixpkgs.nixlore.dev>
In-Reply-To: <128552.rc660154274@nixpkgs.nixlore.dev>
References: <128552@nixpkgs.nixlore.dev> <128552.rc660154274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128552#discussion_r661037615
X-GitHub-Login: SuperSandro2000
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

Why not fetchFromGitHub? Also does ha has tests we can enable?
