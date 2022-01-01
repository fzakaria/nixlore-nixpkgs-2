From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jmp: init at unstable-2021-10-03
Date: Sat, 01 Jan 2022 07:49:56 +0000
Message-ID: <152972.rc777090565@nixpkgs.nixlore.dev>
In-Reply-To: <152972.rc777050061@nixpkgs.nixlore.dev>
References: <152972@nixpkgs.nixlore.dev> <152972.rc777050061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152972#discussion_r777090565
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "jmp"
> +  ];
> +
> +  # checkInputs = [
> +  #   pytest
> +  # ];

Done.
