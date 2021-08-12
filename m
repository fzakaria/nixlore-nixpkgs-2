From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 21:13:34 +0000
Message-ID: <133578.rc688088890@nixpkgs.nixlore.dev>
In-Reply-To: <133578.rc687488868@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev> <133578.rc687488868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#discussion_r688088890
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-chess/default.nix b/pkgs/development/python-modules/python-chess/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pname = "chess";
> +    sha256 = "sha256-lmumSDVZ3A+fOr1vryvKLhBVBGavQjvnmodlY509zTM=";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A chess library for Python, with move generation, move validation, and support for common formats.";

Fixed.
