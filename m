From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: 0.20.0 -> 0.21.0
Date: Fri, 22 Oct 2021 17:02:00 +0000
Message-ID: <141042.rc734708405@nixpkgs.nixlore.dev>
In-Reply-To: <141042.patch.1d596c439e5d@nixpkgs.nixlore.dev>
References: <141042@nixpkgs.nixlore.dev> <141042.patch.1d596c439e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141042#discussion_r734708405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -18,16 +18,16 @@ let
> [...]
>      [ MojoIOLoopForkCall-0-20
>        p.TAPParserSourceHandlerpgTAP
>      ]);
>  
> -  version = "0.20.0";
> -  checksum = "15lb5qwksa508m9bj6d3n4rrjpakfaas9qxspg408bcqfp7pqjw3";
> +  version = "0.21.0";
> +  checksum = "1lg46rf2ahlclan29zx8ag5k4fjp28sc9l02z76f0pvdlj4qnihl";

This should be named sha256 and below should inherit be used.
