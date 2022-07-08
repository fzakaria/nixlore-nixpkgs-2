From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 08 Jul 2022 12:18:50 +0000
Message-ID: <176819.rc916761797@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc916750985@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc916750985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r916761797
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LinusDierheimer";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-OsK78irfO9r6pSEmlN6mFoKhQZgBqIYO8syj5AHH4IE=";
> +  };
> +
> +  nativeBuildInputs = [ cmake makeWrapper pkgconfig ];

What's the difference between the two?
