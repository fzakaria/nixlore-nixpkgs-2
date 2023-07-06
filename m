From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Thu, 06 Jul 2023 11:00:16 +0000
Message-ID: <238657.rc1254278039@nixpkgs.nixlore.dev>
In-Reply-To: <238657.rc1248450457@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.rc1248450457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1254278039
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "LIBTOOL=${lib.getExe libtool}"
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config libtermkey unibilium libtool ];

Fixed as of 8af8d6707d99db02748b7a873ea61edf43a62c88.
