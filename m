From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Thu, 23 Feb 2023 14:55:33 +0000
Message-ID: <217843.rc1115810911@nixpkgs.nixlore.dev>
In-Reply-To: <217843.rc1115757766@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev> <217843.rc1115757766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#discussion_r1115810911
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jefferson/default.nix b/pkgs/development/python-modules/jefferson/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-AUFOA3RuDQ57kt8WPQ4BQ/332n1dBvCvyD08PeX8+KI=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python-lzo
> +    cstruct
> +  ];

Did that and mark it as pyproject.
