From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-z80e: init at 0.5.0
Date: Fri, 16 Oct 2020 20:02:34 +0000
Message-ID: <99288.rc506695038@nixpkgs.nixlore.dev>
In-Reply-To: <99288.rc506658534@nixpkgs.nixlore.dev>
References: <99288@nixpkgs.nixlore.dev> <99288.rc506658534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99288#discussion_r506695038
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/z80e/default.nix b/pkgs/development/tools/knightos/z80e/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KnightOS";
> +    repo = "z80e";
> +    rev = version;
> +    sha256 = "18nnip6nv1pq19bxgd07fv7ci3c5yj8d9cip97a4zsfab7bmbq6k";
> +  };
> +
> +  nativeBuildInputs = [ cmake readline SDL2 ];

Thanks. I might be confused on nativeBuildInputs vs. buildInputs. Is nativeBuildInputs not for libraries etc.?
