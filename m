From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sumtypes: init at 0.1a5
Date: Mon, 02 Nov 2020 19:59:21 +0000
Message-ID: <102516.rc516221179@nixpkgs.nixlore.dev>
In-Reply-To: <102516.rc516196345@nixpkgs.nixlore.dev>
References: <102516@nixpkgs.nixlore.dev> <102516.rc516196345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102516#discussion_r516221179
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sumtypes/default.nix b/pkgs/development/python-modules/sumtypes/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "radix";
> +    repo = "sumtypes";
> +    rev = version;
> +    sha256 = "0wcw1624xxx2h6lliv13b59blg60j8sgf5v2ni3cwx3j4wld4csr";
> +  };
> +
> +  propagatedBuildInputs = [ attrs ];
> +  checkInputs = [ pytest ];

Ah, so that's why no tests were being ran! Thank you, I pushed a fix.
