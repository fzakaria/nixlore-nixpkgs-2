From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.autobahn: adopt, populate passthru.extras-require
Date: Thu, 12 May 2022 17:35:33 +0000
Message-ID: <172113.rc871647870@nixpkgs.nixlore.dev>
In-Reply-To: <172113.rc871589866@nixpkgs.nixlore.dev>
References: <172113@nixpkgs.nixlore.dev> <172113.rc871589866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172113#discussion_r871647870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -1,25 +1,49 @@
> [...]
> +, base58
>  , cbor2
>  , cffi
> +, click
>  , cryptography
> -, fetchPypi
> +, ecdsa
> +  # , eth-abi

They are not packaged yet.
