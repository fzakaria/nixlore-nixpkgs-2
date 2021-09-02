From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python3Packages.versiontag: init at 1.2.0
Date: Thu, 02 Sep 2021 09:20:30 +0000
Message-ID: <135668.rc700907045@nixpkgs.nixlore.dev>
In-Reply-To: <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev> <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668#discussion_r700907045
X-GitHub-Login: fabaff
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

Ups, missed that one. `setuptools` are usually not needed to be part of `buildInputs`.
