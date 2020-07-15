From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse-cli: init at 0.3.6
Date: Wed, 15 Jul 2020 09:30:13 +0000
Message-ID: <93023.rc454918741@nixpkgs.nixlore.dev>
In-Reply-To: <93023.patch.947b742a8b4f@nixpkgs.nixlore.dev>
References: <93023@nixpkgs.nixlore.dev> <93023.patch.947b742a8b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93023#discussion_r454918741
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/clickhouse-cli/default.nix b/pkgs/development/tools/database/clickhouse-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    $out/bin/clickhouse-cli --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/hatarist/clickhouse-cli;

https://github.com/NixOS/rfcs/pull/45

Please quote the url.
