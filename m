From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certbot-dns-google: init at 1.20.0
Date: Fri, 29 Oct 2021 18:33:57 +0000
Message-ID: <142574.rc739454938@nixpkgs.nixlore.dev>
In-Reply-To: <142574.rc739344620@nixpkgs.nixlore.dev>
References: <142574@nixpkgs.nixlore.dev> <142574.rc739344620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142574#discussion_r739454938
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot-dns-google/default.nix b/pkgs/development/python-modules/certbot-dns-google/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  disabled = !isPy3k;
> +
> +  pytestFlagsArray = [ "-o cache_dir=$(mktemp -d)" ];
> +
> +  sourceRoot = "source/${pname}";

I had just followed what other plugins appeared to do. I've swapped it for all plugins now.
