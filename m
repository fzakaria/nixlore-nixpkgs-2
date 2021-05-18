From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-{actdiag,nwdiag,seqdiag}: init at 2.0.0
Date: Tue, 18 May 2021 00:56:30 +0000
Message-ID: <122556.rc633958123@nixpkgs.nixlore.dev>
In-Reply-To: <122556.patch.efbdade43233@nixpkgs.nixlore.dev>
References: <122556@nixpkgs.nixlore.dev> <122556.patch.efbdade43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122556#discussion_r633958123
X-GitHub-Login: SuperSandro2000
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

Are those required for tests? If they are not required at all please remove them from the setup.py.
