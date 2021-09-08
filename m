From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: init at 0.14.0
Date: Wed, 08 Sep 2021 17:55:10 +0000
Message-ID: <136806.rc704648842@nixpkgs.nixlore.dev>
In-Reply-To: <136806.rc702887061@nixpkgs.nixlore.dev>
References: <136806@nixpkgs.nixlore.dev> <136806.rc702887061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136806#discussion_r704648842
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url = "https://github.com/pkolaczk/${pname}";
> +    rev = "v${version}";
> +    sha256 = "1ni5amy903cy822yhw070bcrrixrw2m1vr66q1h32bc98pyv4w05";
> +  };
> +
> +  cargoSha256 = "1gcb46k7bwdfsf6hyvmi6dna1nf6myzy63bhjfp0wy7c8g4m2mg8";
> +
> +  nativeBuildInputs = [ pkg-config udev ];

`buildInputs` is usually for stuff like libraries and `nativeBuildInputs` is usually for stuff like build tools
