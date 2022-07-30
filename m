From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trectools: init at 0.0.49
Date: Sat, 30 Jul 2022 13:26:28 +0000
Message-ID: <180500.rc933805492@nixpkgs.nixlore.dev>
In-Reply-To: <180500.rc922748058@nixpkgs.nixlore.dev>
References: <180500@nixpkgs.nixlore.dev> <180500.rc922748058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180500#discussion_r933805492
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    scikit-learn
> +    scipy
> +    lxml
> +    beautifulsoup4
> +    matplotlib
> +    sarge
> +  ];
> +

Added pythonImportsCheck, but as far as I can tell, by the tests succeeding, no checkInputs are needed.
