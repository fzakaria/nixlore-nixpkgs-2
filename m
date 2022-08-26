From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Fri, 26 Aug 2022 11:26:00 +0000
Message-ID: <172731.rc955945458@nixpkgs.nixlore.dev>
In-Reply-To: <172731@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r955945458
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-pallets-theme/default.nix b/pkgs/development/python-modules/sphinx-pallets-theme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "pallets";
> +    repo = "pallets-sphinx-themes";
> +    rev = version;
> +    sha256 = "0nvznv6abmkkda2fahydd4rykd94rmz74hx5aypv6j22zvf5pj8b";
> +  };

can you use `fetchPypi`?
