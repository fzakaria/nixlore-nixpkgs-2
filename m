From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.west: init at 0.7.2
Date: Wed, 08 Jul 2020 17:31:06 +0000
Message-ID: <92713.rc451711868@nixpkgs.nixlore.dev>
In-Reply-To: <92713.rc451698569@nixpkgs.nixlore.dev>
References: <92713@nixpkgs.nixlore.dev> <92713.rc451698569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92713#discussion_r451711868
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/west/default.nix b/pkgs/development/python-modules/west/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pyyaml
> +    pykwalify
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +

Good point, thank you. Fixed and force-pushed.
