From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 15:27:26 +0000
Message-ID: <100085.rc502801827@nixpkgs.nixlore.dev>
In-Reply-To: <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502801827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  makeFlags = [ "CFLAGS=-O2" "PREFIX=${placeholder "out"}" ];
> +
> +  preInstall = ''
> +    mkdir -p ${placeholder "out"}/bin
> +    mkdir -p ${placeholder "out"}/lib
> +    mkdir -p ${placeholder "out"}/share/man/man1
> +  '';

With the patches, this is not necessary.
