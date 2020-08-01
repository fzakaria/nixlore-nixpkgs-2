From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulture: init at 1.6
Date: Sat, 01 Aug 2020 22:35:15 +0000
Message-ID: <94396.rc464006905@nixpkgs.nixlore.dev>
In-Reply-To: <94396.rc463985347@nixpkgs.nixlore.dev>
References: <94396@nixpkgs.nixlore.dev> <94396.rc463985347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94396#discussion_r464006905
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vulture/default.nix b/pkgs/development/python-modules/vulture/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1sbwbwkpk3s7iwnwsdrvj1ydw9lgbn3xqhji7f8y5y6vvr77i53v";
> +  };
> +
> +  buildInputs = [ setuptools tox ];

Fixed in 63cacba. I ended up removing `tox` altogether and using `pytest` (https://github.com/NixOS/nixpkgs/pull/94396#issuecomment-667591019).
