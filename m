From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcon: init at 0.5
Date: Mon, 31 Aug 2020 15:50:27 +0000
Message-ID: <89227.rc480222799@nixpkgs.nixlore.dev>
In-Reply-To: <89227.patch.5d0fc4a5a576@nixpkgs.nixlore.dev>
References: <89227@nixpkgs.nixlore.dev> <89227.patch.5d0fc4a5a576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89227#discussion_r480222799
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rcon/default.nix b/pkgs/tools/networking/rcon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "n0la";
> +    repo = "rcon";
> +    rev = version;
> +    sha256 = "1jsnmsm2qkiv8dan1yncx0qp6zfkcbyvf81c7xwpv6r499ijw1nb";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

for new packages, we prefer not to use the alias
```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
