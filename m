From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Sat, 03 Jul 2021 08:56:45 +0000
Message-ID: <118185.rc663339702@nixpkgs.nixlore.dev>
In-Reply-To: <118185.rc629728846@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev> <118185.rc629728846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#discussion_r663339702
X-GitHub-Login: roberth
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

Can this line be removed?
