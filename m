From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cairosvg: 2.5.1 -> 2.5.2; pythonPackages.celery: add missing requirement; cleanups, format,
Date: Mon, 08 Mar 2021 07:54:57 +0000
Message-ID: <115361.rc589227685@nixpkgs.nixlore.dev>
In-Reply-To: <115361.patch.2d3effa0d046@nixpkgs.nixlore.dev>
References: <115361@nixpkgs.nixlore.dev> <115361.patch.2d3effa0d046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115361#discussion_r589227685
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
> @@ -1,25 +1,44 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "bfa0deea7fa0b9b2f29e41b747a915c249dbca731a4667c2917e47ff96e773e0";
> +    sha256 = "sha256-sLmSnPXboAUXjXRqgDb88AJVUPSYylTbYYczIjhHg7w=";
>    };
>  
> +  buildInputs = [ pytest-runner ];

nativeBuildInputs because it is required by the build system
