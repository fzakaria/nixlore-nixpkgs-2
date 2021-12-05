From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtree: init at 2.0.0
Date: Sun, 05 Dec 2021 09:09:54 +0000
Message-ID: <148567.rc762532555@nixpkgs.nixlore.dev>
In-Reply-To: <148567.rc762521990@nixpkgs.nixlore.dev>
References: <148567@nixpkgs.nixlore.dev> <148567.rc762521990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148567#discussion_r762532555
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termcolor/default.nix b/pkgs/development/libraries/termcolor/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cmakeFlags = [ "-DTERMCOLOR_TESTS=ON" ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    ./test_termcolor
> +  '';

Fixed in 86d00441b0e59e9d915b4ffd675e2a68642aa3da
