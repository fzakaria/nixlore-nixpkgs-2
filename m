From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Thu, 24 Aug 2023 07:23:10 +0000
Message-ID: <251060.rc1303912113@nixpkgs.nixlore.dev>
In-Reply-To: <251060.rc1303694392@nixpkgs.nixlore.dev>
References: <251060@nixpkgs.nixlore.dev> <251060.rc1303694392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251060#discussion_r1303912113
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "ssl-proxy";
> +    rev = "v${version}";
> +    hash = "sha256-c9BLdDlkrg1z1QrO+vEAVyPtrV/nQcYlGXFmwfAOSpQ=";
> +  };
> +
> +  vendorHash = "sha256-310K9ZSxy/OQ4HYFCcHQaj4NQwzATrOZ2YkhiSkhY5I=";
> +
> +  testPhase = ''

There is no such thing as a `testPhase`. Maybe you meant `checkPhase`?

https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
