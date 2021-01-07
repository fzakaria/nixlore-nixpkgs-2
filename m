From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyairvisual: 5.0.4 -> 5.0.5
Date: Thu, 07 Jan 2021 16:05:39 +0000
Message-ID: <108677.rc553423450@nixpkgs.nixlore.dev>
In-Reply-To: <108677.patch.718840435968@nixpkgs.nixlore.dev>
References: <108677@nixpkgs.nixlore.dev> <108677.patch.718840435968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108677#discussion_r553423450
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "bachya";
>      repo = pname;
>      rev = version;
> -    sha256 = "0z769xrb6w6bhqcq02sjryl1qyvk9dc1xfn06fc3mdqnrbr0xxj3";
> +    sha256 = "0jjvng3py5g97gvx6rdbk5zxbn5rw8gq1ki4qi4vfsypchxbpz2q";
>    };
>  
>    nativeBuildInputs = [ poetry ];

Please create an upstream issue to migrate the build-backend to `poetry-core`. See https://github.com/NixOS/nixpkgs/issues/103325.
