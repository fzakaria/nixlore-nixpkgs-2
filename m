From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Sun, 17 Jan 2021 23:50:33 +0000
Message-ID: <107730.rc559258471@nixpkgs.nixlore.dev>
In-Reply-To: <107730.rc553431318@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev> <107730.rc553431318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#discussion_r559258471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gl-gsync-demo/default.nix b/pkgs/games/gl-gsync-demo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "gl-gsync-demo";
> +    rev = "4fd963a8ad880dc2d846394c8c80b2091a119591";
> +    sha256 = "1innsmpsd9n9ih80v16rhj2ijrl28jd7x6a4jmxdirba7mjibm8d";
> +  };
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version src;

> There is no official guide on this, it's 100% personal preference.

Let ins are for new packages are generally only used in two cases: you can't use rec because you need to eval something recursively and when you are inputting other fetchers. Please follow that and change this. Other than this PR is fine and could be merged.
