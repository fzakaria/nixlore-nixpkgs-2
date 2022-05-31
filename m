From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astral: init at 5.7.1
Date: Tue, 31 May 2022 07:04:39 +0000
Message-ID: <175477.rc885272822@nixpkgs.nixlore.dev>
In-Reply-To: <175477.rc884920468@nixpkgs.nixlore.dev>
References: <175477@nixpkgs.nixlore.dev> <175477.rc884920468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175477#discussion_r885272822
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/astral/default.nix b/pkgs/applications/science/biology/astral/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    patchShebangs ./make.sh
> +    ./make.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    mkdir -p $out/share/lib
> +    mkdir -p $out/bin

check!
