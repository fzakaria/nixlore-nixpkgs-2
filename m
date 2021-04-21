From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.qiling: init at 1.2.3
Date: Wed, 21 Apr 2021 00:25:38 +0000
Message-ID: <120006.rc617120110@nixpkgs.nixlore.dev>
In-Reply-To: <120006.patch.19fe713b7339@nixpkgs.nixlore.dev>
References: <120006@nixpkgs.nixlore.dev> <120006.patch.19fe713b7339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120006#discussion_r617120110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-registry/default.nix b/pkgs/development/python-modules/python-registry/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "99185f67d5601be3e7843e55902d5769aea1740869b0882f34ff1bd4b43b1eb2";
> +  };
> +
> +  propagatedBuildInputs = [
> +    enum-compat
> +    unicodecsv
> +  ];
> +

Missing checkPhase and pythonImportsCheck.
