From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rtoml: init at 0.6.1
Date: Mon, 10 May 2021 18:40:34 +0000
Message-ID: <122400.rc629592911@nixpkgs.nixlore.dev>
In-Reply-To: <122400.rc629160130@nixpkgs.nixlore.dev>
References: <122400@nixpkgs.nixlore.dev> <122400.rc629160130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122400#discussion_r629592911
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtoml/default.nix b/pkgs/development/python-modules/rtoml/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    name = "${pname}-${version}";
> +    sha256 = "1q082sdac5vm4l3b45rfjp4vppp9y9qhagdjqqfdz8gdhm1k8yyy";
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    setuptools-rust
> +    rustc
> +    cargo

well that's non-obvious xD
thanks
