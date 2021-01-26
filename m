From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioasuswrt: init at 1.3.2
Date: Tue, 26 Jan 2021 22:32:14 +0000
Message-ID: <110587.rc564879579@nixpkgs.nixlore.dev>
In-Reply-To: <110587.rc563154953@nixpkgs.nixlore.dev>
References: <110587@nixpkgs.nixlore.dev> <110587.rc563154953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110587#discussion_r564879579
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kennedyshead";
> +    repo = pname;
> +    rev = "V${version}";
> +    sha256 = "1vqihb5fgphb03867b90aayfnnrssda7vs97f84q7s4cwgjxi9lg";
> +  };
> +
> +  nativeBuildInputs = [ pytest-runner ];

Removed by patch now.

https://github.com/kennedyshead/aioasuswrt/pull/63
