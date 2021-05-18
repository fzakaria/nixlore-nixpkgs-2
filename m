From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-{actdiag,nwdiag,seqdiag}: init at 2.0.0
Date: Tue, 18 May 2021 17:24:16 +0000
Message-ID: <122556.rc634602538@nixpkgs.nixlore.dev>
In-Reply-To: <122556.rc633958123@nixpkgs.nixlore.dev>
References: <122556@nixpkgs.nixlore.dev> <122556.rc633958123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122556#discussion_r634602538
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix b/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-THJ1ra/W2X/lQaDjGbL27VMn0lWPJApwgKMrPhL0JY0=";
> +  };
> +
> +  buildInputs = [ mock sphinx-testing ];

They aren't there anymore, I've removed them.
