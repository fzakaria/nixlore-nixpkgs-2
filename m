From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Wed, 12 Jan 2022 17:39:32 +0000
Message-ID: <154773.rc783301794@nixpkgs.nixlore.dev>
In-Reply-To: <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r783301794
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "PiJuice";
> +    # Unfortunately this project doesn't tag releases. This commit altered the
> +    # __version__ field in pijuice.py
> +    rev = "3ba6719ab614a3dc7495d5d9c900dd4ea977c7e3";
> +    sha256 = "GoNN07YgVaktpeY5iYDbfpy5fxkU1x0V3Sb1hgGAQt4=";
> +  };
> +
> +  patches = [

Always explain the reason why are you including a patch (whether it is a local patch or a downloaded via `fetchpatch`).
