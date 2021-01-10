From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Sun, 10 Jan 2021 12:02:20 +0000
Message-ID: <107730.rc554557277@nixpkgs.nixlore.dev>
In-Reply-To: <107730.rc553431318@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev> <107730.rc553431318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#discussion_r554557277
X-GitHub-Login: Atemu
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

There is no official guide on this, it's 100% personal preference.
