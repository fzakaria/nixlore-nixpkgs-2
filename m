From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc-select: init at 0.2.1
Date: Thu, 05 Aug 2021 10:22:25 +0000
Message-ID: <131943.rc683326636@nixpkgs.nixlore.dev>
In-Reply-To: <131943.rc679173726@nixpkgs.nixlore.dev>
References: <131943@nixpkgs.nixlore.dev> <131943.rc679173726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131943#discussion_r683326636
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solc-select/default.nix b/pkgs/development/python-modules/solc-select/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-6VawTcffIgnR+zuC4rti+Ocwu1VMTX+VihT/L7LzchI=";
> +  };
> +
> +  # no tests
> +  doCheck = false;

added
