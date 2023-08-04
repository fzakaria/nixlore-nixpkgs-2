From: "70m6" <70m6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Fri, 04 Aug 2023 17:54:10 +0000
Message-ID: <246209.rc1284702704@nixpkgs.nixlore.dev>
In-Reply-To: <246209.rc1278614879@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev> <246209.rc1278614879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#discussion_r1284702704
X-GitHub-Login: 70m6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/numcpp/default.nix b/pkgs/development/libraries/numcpp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [cmake];
> +
> +  buildInputs = [boost];
> +
> +  postInstall = ''
> +    sed -i s/\$\{PACKAGE_PREFIX_DIR}// $out/share/NumCpp/cmake/NumCppConfig.cmake

okay i moved to that method
