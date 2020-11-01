From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ppscore: init at 1.1.1
Date: Sun, 01 Nov 2020 15:25:27 +0000
Message-ID: <102352.rc515635221@nixpkgs.nixlore.dev>
In-Reply-To: <102352.patch.8aa15a1a10b2@nixpkgs.nixlore.dev>
References: <102352@nixpkgs.nixlore.dev> <102352.patch.8aa15a1a10b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102352#discussion_r515635221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ppscore/default.nix b/pkgs/development/python-modules/ppscore/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = version;
> +    sha256 = "11y6axhj0nlagf7ax6gas1g06krrmddb1jlmf0mmrmyi7z0vldk2";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest

Please use ``pytestCheckHook``.
