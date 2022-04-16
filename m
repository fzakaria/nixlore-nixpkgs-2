From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Sat, 16 Apr 2022 17:19:55 +0000
Message-ID: <168930.rc851651865@nixpkgs.nixlore.dev>
In-Reply-To: <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r851651865
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "papojari";
> +    repo = "kabeljau";
> +    rev = "c34b6981e508a3049c24a02119240bb110cc1e56";
> +    sha256 = "sha256-K7dl6ffkC0Ab29a8ks+NyBHJ67xPkBQ2rhzuhdlv8sk=";
> +  };
> +
> +  buildInputs = [ bash dialog ];

Pretty sure this is unnecessary
