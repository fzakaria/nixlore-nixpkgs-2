From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graph-cli: init at 0.1.7
Date: Sat, 16 Jan 2021 20:04:17 +0000
Message-ID: <109562.rc559029056@nixpkgs.nixlore.dev>
In-Reply-To: <109562.patch.dcfc3b1d2294@nixpkgs.nixlore.dev>
References: <109562@nixpkgs.nixlore.dev> <109562.patch.dcfc3b1d2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109562#discussion_r559029056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graph-cli/default.nix b/pkgs/tools/graphics/graph-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "graph_cli" ];
> +
> +  meta = with lib; {
> +    description = "A CLI to create graphs from CSV files";
> +    homepage = "https://github.com/mcastorina/graph-cli/";
> +    license = with licenses; [ gpl3 ];

gpl3Plus or gpl3Only?
