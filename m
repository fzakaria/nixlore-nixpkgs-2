From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 21:14:59 +0000
Message-ID: <133578.rc688089709@nixpkgs.nixlore.dev>
In-Reply-To: <133578.rc687492753@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev> <133578.rc687492753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#discussion_r688089709
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-chess/default.nix b/pkgs/development/python-modules/python-chess/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A chess library for Python, with move generation, move validation, and support for common formats.";
> +    homepage = "https://github.com/niklasf/python-chess";
> +    license = licenses.gpl3Plus;

Added myself as maintainer. I didn't know if I could just add my name to the list.
