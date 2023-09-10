From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] youtrack: 2022.3.65371 -> 2023.3.23390
Date: Sun, 10 Sep 2023 09:03:09 +0000
Message-ID: <254214.rc1320727348@nixpkgs.nixlore.dev>
In-Reply-To: <254214.r1618779254@nixpkgs.nixlore.dev>
References: <254214@nixpkgs.nixlore.dev> <254214.r1618779254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254214#discussion_r1320727348
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jetbrains/youtrack/default.nix b/pkgs/servers/jetbrains/youtrack/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ];
> +
> +    src = fetchzip {
> +      url = "https://download.jetbrains.com/charisma/youtrack-${version}.zip";
> +      inherit hash;
> +    };
> +
> +    nativeBuildInputs = [ makeWrapper p7zip ];

I haven't tried that myself but wouldn't `makeBinaryWrapper` work as well?
