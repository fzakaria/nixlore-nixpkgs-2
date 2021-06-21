From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programmer-calculator: init at 2.1
Date: Mon, 21 Jun 2021 10:31:43 +0000
Message-ID: <127355.rc655262031@nixpkgs.nixlore.dev>
In-Reply-To: <127355.rc654954068@nixpkgs.nixlore.dev>
References: <127355@nixpkgs.nixlore.dev> <127355.rc654954068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127355#discussion_r655262031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/programmer-calculator/default.nix b/pkgs/applications/science/math/programmer-calculator/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alt-romes";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1vvpbj24ijl9ma0h669n9x0z1im3vqdf8zf2li0xf5h97b14gmv0";
> +  };
> +
> +  buildInputs = [ gcc ncurses ];

darwin by default uses clang. To force gcc please use gccStdenv.
