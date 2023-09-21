From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dns-lexicon: init at 3.14.1 and add aviallon to maintainers
Date: Thu, 21 Sep 2023 03:56:52 +0000
Message-ID: <255084.rc1332410455@nixpkgs.nixlore.dev>
In-Reply-To: <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
References: <255084@nixpkgs.nixlore.dev> <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255084#discussion_r1332410455
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Analogj";
> +    repo = "lexicon";
> +    rev = "v${version}";
> +    hash = "sha256-flK2G9mdUWMUACQPo6TqYZ388EacIqkq//tCzUS+Eo8=";
> +  };

Moving the `src` after the `format` makes it easier to read since it is in the same order as the other packages.
