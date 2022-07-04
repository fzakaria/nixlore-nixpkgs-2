From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 20:08:00 +0000
Message-ID: <174634.rc913250927@nixpkgs.nixlore.dev>
In-Reply-To: <174634.patch.d510730093d2@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev> <174634.patch.d510730093d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913250927
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qscreenshot/default.nix b/pkgs/applications/graphics/qscreenshot/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +  preConfigure = "cd qScreenshot";
>  
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +  buildInputs = [
> +    qtbase
> +    qttools

nativeBuildInputs
