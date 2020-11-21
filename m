From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Sat, 21 Nov 2020 01:00:59 +0000
Message-ID: <104439.rc528043787@nixpkgs.nixlore.dev>
In-Reply-To: <104439.patch.2e169e744d49@nixpkgs.nixlore.dev>
References: <104439@nixpkgs.nixlore.dev> <104439.patch.2e169e744d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104439#discussion_r528043787
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  nativeBuildInputs = [ postgresql ];
> +  propagatedBuildInputs = [ six cffi ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An implementation of the psycopg2 module using cffi";
> +    license = with licenses; [ lgpl3Plus ];

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
