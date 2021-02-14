From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libnacl: 1.7.1 -> 1.7.2
Date: Sun, 14 Feb 2021 22:47:39 +0000
Message-ID: <113050.rc575876883@nixpkgs.nixlore.dev>
In-Reply-To: <113050.patch.8f227521a33f@nixpkgs.nixlore.dev>
References: <113050@nixpkgs.nixlore.dev> <113050.patch.8f227521a33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113050#discussion_r575876883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libnacl/default.nix b/pkgs/development/python-modules/libnacl/default.nix
> @@ -1,33 +1,41 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "10rpim9lf0qd861a3miq8iqg8w87slqwqni7nq66h72jdk130axg";
> +    sha256 = "sha256-nttR9PQimhqd2pByJ5IJzJ4RmSI4y7lcX7a7jcK+vqc=";
>    };
>  
> -  checkInputs = [ pytest ];
>    propagatedBuildInputs = [ libsodium ];

Shouldn't it sufficient for this to be in `buildInputs`?
