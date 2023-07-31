From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxysql: 2.5.3 -> 2.5.4
Date: Mon, 31 Jul 2023 09:39:48 +0000
Message-ID: <246154.rc1279050110@nixpkgs.nixlore.dev>
In-Reply-To: <246154.rc1278971155@nixpkgs.nixlore.dev>
References: <246154@nixpkgs.nixlore.dev> <246154.rc1278971155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246154#discussion_r1279050110
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/proxysql/default.nix b/pkgs/servers/sql/proxysql/default.nix
> @@ -67,9 +67,7 @@ stdenv.mkDerivation rec {
>      zlib
>    ];
>  
> -  enableParallelBuilding = true;

This: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/unnecessary-parallel-building.md
