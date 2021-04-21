From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.tern: init at 2.5.0
Date: Wed, 21 Apr 2021 00:43:29 +0000
Message-ID: <119995.rc617125704@nixpkgs.nixlore.dev>
In-Reply-To: <119995.patch.7cc689a6b1ab@nixpkgs.nixlore.dev>
References: <119995@nixpkgs.nixlore.dev> <119995.patch.7cc689a6b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119995#discussion_r617125704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debut/default.nix b/pkgs/development/python-modules/debut/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rm configure
> +  '';
> +
> +  propagatedBuildInputs = [
> +    chardet
> +    attrs
> +  ];
> +

missing checkPhase and pythonImportsCheck.
