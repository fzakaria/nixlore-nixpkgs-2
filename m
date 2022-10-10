From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcoro: init version 0.6
Date: Mon, 10 Oct 2022 09:15:37 +0000
Message-ID: <194669.rc991073742@nixpkgs.nixlore.dev>
In-Reply-To: <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev> <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669#discussion_r991073742
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ cmake  ];
> +
> +  propagatedBuildInputs = [ c-ares openssl.dev tl-expected];
> +  #buildInputs = [ openssl.dev ];
> +  #patches = [ ./cmake_install.patch ];
> +  #patchFlags = [ "-p2" ];

Remove unnecessary comments.
