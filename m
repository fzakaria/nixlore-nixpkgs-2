From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidlna: fix build
Date: Sat, 01 Oct 2022 21:13:17 +0000
Message-ID: <193758.rc985145428@nixpkgs.nixlore.dev>
In-Reply-To: <193758.rc984998085@nixpkgs.nixlore.dev>
References: <193758@nixpkgs.nixlore.dev> <193758.rc984998085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193758#discussion_r985145428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libid3tag/default.nix b/pkgs/development/libraries/libid3tag/default.nix
> @@ -29,6 +20,16 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  strictDeps = true;
> +
> +  setOutputFlags = false;
> +
> +  outputs = [ "out" "dev" ];

Hmmm, good question. I don't know.
