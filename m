From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Fri, 17 Mar 2023 12:38:43 +0000
Message-ID: <220853.rc1140183376@nixpkgs.nixlore.dev>
In-Reply-To: <220853@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1140183376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wine-nine-standalone/nine.nix b/pkgs/misc/wine-nine-standalone/nine.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "--prefix" "${placeholder "out"}"
> +    "--cross-file" "tools/cross-wine${arch}"
> +  ];
> +
> +  meta = rec {
> +    description = "Standalone Gallium Nine library for Wine";
> +    homepage = "https://github.com/${src.owner}/${pname}";
> +    changelog = "${homepage}/releases";

Please use clickable links
