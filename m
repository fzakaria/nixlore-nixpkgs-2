From: "MaskedBelgian" <MaskedBelgian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python3Packages.versiontag: init at 1.2.0
Date: Thu, 02 Sep 2021 12:02:05 +0000
Message-ID: <135668.rc701015619@nixpkgs.nixlore.dev>
In-Reply-To: <135668.rc700907045@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev> <135668.rc700907045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668#discussion_r701015619
X-GitHub-Login: MaskedBelgian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versiontag/default.nix b/pkgs/development/python-modules/versiontag/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "thelabnyc";
> +    repo = "python-versiontag";
> +    rev = "r${version}";
> +    sha256 = "1axv2214ykgv5adajv10v2zy5fr9v77db54rkik6ja29p66zl90n";
> +  };
> +
> +  checkInputs = [ git ];
> +  buildInputs = [ setuptools ];

You're right, it builds and run without setuptools.
Changes have been done.
