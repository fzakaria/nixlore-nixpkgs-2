From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Thu, 28 Nov 2024 09:35:43 +0000
Message-ID: <258143.rc1861824069@nixpkgs.nixlore.dev>
In-Reply-To: <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1861824069
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "${version}";
> +    hash = "sha256-yaR3eCUbK2KTpvzO2G5sr+NEJ2mDnzJzzzwlU780zqU=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs =
> +    [
> +      pkg-config

pkg-config, qttools and doxygen are usually `nativeBuildInputs`, used to find dependencies before compiling, generate translations and documents
