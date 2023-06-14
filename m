From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Wed, 14 Jun 2023 17:46:11 +0000
Message-ID: <237151.rc1229969964@nixpkgs.nixlore.dev>
In-Reply-To: <237151.rc1229462024@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.rc1229462024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1229969964
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    texinfo
> +    unzip
> +    which
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  buildPhase = ''

I had no idea they needed to be manually invoked. Thank you.
