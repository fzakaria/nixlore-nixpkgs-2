From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_11: init at 2.11.0
Date: Mon, 29 Aug 2022 12:52:59 +0000
Message-ID: <188777.rc957285890@nixpkgs.nixlore.dev>
In-Reply-To: <188777.patch.6e56024e67fb@nixpkgs.nixlore.dev>
References: <188777@nixpkgs.nixlore.dev> <188777.patch.6e56024e67fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188777#discussion_r957285890
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -84,7 +84,13 @@ in lib.makeExtensible (self: {
>      patches = [ ./patches/flaky-tests.patch ];
>    };
>  
> -  stable = self.nix_2_10;
> +  nix_2_11 = common {
> +    version = "2.11.0";
> +    sha256 = "sha256-9+rpYzI+SmxJn+EbYxjGv68Ucp22bdFUSy/4LkHkkDQ=";
> +    patches = [ ./patches/flaky-tests.patch ];

Is this still needed?
