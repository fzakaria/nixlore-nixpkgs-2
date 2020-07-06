From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Mon, 06 Jul 2020 00:27:17 +0000
Message-ID: <92385.rc449936533@nixpkgs.nixlore.dev>
In-Reply-To: <92385.rc449930324@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev> <92385.rc449930324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#discussion_r449936533
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "schollii";
> +    repo = "pypubsub";
> +    rev = "v4.0.3";
> +    sha256 = "02j74w28wzmdvxkk8i561ywjgizjifq3hgcl080yj0rvkd3wivlb";
> +  };
> +
> +  doCheck = false;

Done!
