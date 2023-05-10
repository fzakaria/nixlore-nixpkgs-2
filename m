From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fx2: 0.9 -> 0.11
Date: Wed, 10 May 2023 20:55:29 +0000
Message-ID: <231154.rc1190386649@nixpkgs.nixlore.dev>
In-Reply-To: <231154.patch.05da21a82aab@nixpkgs.nixlore.dev>
References: <231154@nixpkgs.nixlore.dev> <231154.patch.05da21a82aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231154#discussion_r1190386649
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fx2/default.nix b/pkgs/development/python-modules/fx2/default.nix
> @@ -9,22 +9,22 @@
> [...]
> +    hash = "sha256-uJpXsUMFqJY7mjj1rtfc0XWEfNDxO1xXobgBDGFHnp4=";
>    };
>  
>    nativeBuildInputs = [ sdcc ];
>  
>    propagatedBuildInputs = [ libusb1 crcmod ];
>  
>    preBuild = ''

Upstream moved to `pyproject.toml`; see https://libfx2.readthedocs.io/en/latest/prerequisites.html.
