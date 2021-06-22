From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programmer-calculator: init at 2.1
Date: Tue, 22 Jun 2021 14:05:27 +0000
Message-ID: <127355.rc656256057@nixpkgs.nixlore.dev>
In-Reply-To: <127355.rc654954068@nixpkgs.nixlore.dev>
References: <127355@nixpkgs.nixlore.dev> <127355.rc654954068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127355#discussion_r656256057
X-GitHub-Login: cjab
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

Thanks! Switched to `gccStdenv`.
