From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Wed, 24 Nov 2021 22:42:09 +0000
Message-ID: <147307.rc756462845@nixpkgs.nixlore.dev>
In-Reply-To: <147307.rc756456107@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev> <147307.rc756456107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#discussion_r756462845
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-/ZEMZIH/ImuZ2gh5bwB0FlaWnG/ELxfBGEJ2SuNSEb8=";
> +  };
> +
> +  propagatedBuildInputs = [ pyopenssl ];
> +
> +  checkInputs = [ pytestCheckHook requests tox ];

Right you are!
