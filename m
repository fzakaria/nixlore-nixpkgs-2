From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Fri, 07 Apr 2023 21:54:08 +0000
Message-ID: <225226.rc1160986184@nixpkgs.nixlore.dev>
In-Reply-To: <225226.patch.27e4ed7bc051@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev> <225226.patch.27e4ed7bc051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#discussion_r1160986184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/w1thermsensor/default.nix b/pkgs/development/python-modules/w1thermsensor/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    tomli
> +  ];
> +
> +  pythonImportsCheck = [
> +    "w1thermsensor"
> +  ];
> +
> +  propagatedBuildInputs = [ aiofiles click ];

Please move this up below `nativeBuildInputs` and expand the list to one item per line,
