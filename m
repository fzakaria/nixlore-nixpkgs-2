From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioasuswrt: init at 1.3.2
Date: Sat, 23 Jan 2021 13:49:54 +0000
Message-ID: <110587.rc563154953@nixpkgs.nixlore.dev>
In-Reply-To: <110587.patch.da5308523e81@nixpkgs.nixlore.dev>
References: <110587@nixpkgs.nixlore.dev> <110587.patch.da5308523e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110587#discussion_r563154953
X-GitHub-Login: SuperSandro2000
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

I think that requirement should be patched out.
