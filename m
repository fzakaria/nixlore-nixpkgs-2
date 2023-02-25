From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pglast: 4.1 -> 5.0
Date: Sat, 25 Feb 2023 00:13:46 +0000
Message-ID: <217432.rc1117822237@nixpkgs.nixlore.dev>
In-Reply-To: <217432.rc1112737701@nixpkgs.nixlore.dev>
References: <217432@nixpkgs.nixlore.dev> <217432.rc1112737701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217432#discussion_r1117822237
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglast/default.nix b/pkgs/development/python-modules/pglast/default.nix
> @@ -43,5 +43,6 @@ buildPythonPackage rec {
>      changelog = "https://github.com/lelit/pglast/raw/v${version}/CHANGES.rst";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ marsam ];
> +    mainProgram = "pgpp";

I'm not sure. I use this package mostly as sql parser, and only sometimes I use the cli to check whether a sql/plpgsql file is valid. Also, I don't think the cli is its main intent, because while it tries preserve comments, sometimes it's not accurate as libpg_query doesn't carry their exact location.
But I don't have a strong opinion, feel free to add it if you find it useful.
