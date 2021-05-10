From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Mon, 10 May 2021 22:52:55 +0000
Message-ID: <118185.rc629733031@nixpkgs.nixlore.dev>
In-Reply-To: <118185.rc629728846@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev> <118185.rc629728846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#discussion_r629733031
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/num-utils/default.nix b/pkgs/tools/text/num-utils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.5";
> +
> +  src = fetchurl {
> +    url = "https://suso.suso.org/programs/num-utils/downloads/num-utils-${version}.tar.gz";
> +    sha256 = "0kn6yskjww2agcqvas5l2xp55mp4njdxqkdicchlji3qzih2fn83";
> +  };
> +
> +  buildInputs = [ perl ];

It's not used at build time anymore, I removed that dependency
