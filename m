From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Sun, 06 Aug 2023 12:01:59 +0000
Message-ID: <247425.rc1285208476@nixpkgs.nixlore.dev>
In-Reply-To: <247425.rc1285191205@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.rc1285191205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1285208476
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -1,31 +1,38 @@
> [...]
> +  version = "v0.7.11";
>  
> -  src = fetchCrate {
> -    inherit pname version;
> -    hash = "sha256-m0hi5u4BcRcEDEpg1BoWXc25dfhD6+OJtqSZfSdV0HM=";
> +  src = fetchFromGitHub {
> +    owner = "tramhao";
> +    repo = pname;

DRY = Don't Repeat Yourself
