From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagelfar: init at 1.3.3
Date: Mon, 16 Jan 2023 12:50:14 +0000
Message-ID: <199106.rc1071205796@nixpkgs.nixlore.dev>
In-Reply-To: <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
References: <199106@nixpkgs.nixlore.dev> <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199106#discussion_r1071205796
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nagelfar/default.nix b/pkgs/development/tools/nagelfar/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    mkdir -pv $out/bin

Can get away with `install -Dm`
