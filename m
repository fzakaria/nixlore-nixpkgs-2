From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: init at 0.23.0
Date: Wed, 11 May 2022 19:37:33 +0000
Message-ID: <172545.rc870681800@nixpkgs.nixlore.dev>
In-Reply-To: <172545.patch.47055affcb95@nixpkgs.nixlore.dev>
References: <172545@nixpkgs.nixlore.dev> <172545.patch.47055affcb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172545#discussion_r870681800
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "ducc0_" + myversion;
> +    sha256 = "dOc3TihtoRuLfniC9zQ1MEbnvGJHzFZfZ8+J8Dnw6Lk=";
> +  };
> +
> +  buildInputs = [ pybind11 ];
> +  propagatedBuildInputs = [ numpy ];
> +
> +  checkInputs = [ pytest ];

Please use `pytestCheckHook` if possible.
