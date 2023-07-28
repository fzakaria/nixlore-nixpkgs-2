From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ttstokenizer: init at 1.0.0
Date: Fri, 28 Jul 2023 01:41:43 +0000
Message-ID: <245805.rc1276993804@nixpkgs.nixlore.dev>
In-Reply-To: <245805.patch.868a22fc5974@nixpkgs.nixlore.dev>
References: <245805@nixpkgs.nixlore.dev> <245805.patch.868a22fc5974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245805#discussion_r1276993804
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttstokenizer/default.nix b/pkgs/development/python-modules/ttstokenizer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    anyascii
> +    inflect
> +    nltk
> +    numpy
> +  ];
> +

please add `doCheck = false` with a comment.
