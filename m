From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfronius: init at 0.5.2
Date: Thu, 08 Jul 2021 11:51:16 +0000
Message-ID: <128552.rc666121358@nixpkgs.nixlore.dev>
In-Reply-To: <128552.rc660154274@nixpkgs.nixlore.dev>
References: <128552@nixpkgs.nixlore.dev> <128552.rc660154274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128552#discussion_r666121358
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

Upstream has added a tag yesterday. Thus, now GitHub is used and the tests are running.
