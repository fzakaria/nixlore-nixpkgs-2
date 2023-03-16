From: "SilverCoder" <SilverCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: updated runtime hash
Date: Thu, 16 Mar 2023 08:01:34 +0000
Message-ID: <221438.rc1138256861@nixpkgs.nixlore.dev>
In-Reply-To: <221438.rc1138248070@nixpkgs.nixlore.dev>
References: <221438@nixpkgs.nixlore.dev> <221438.rc1138248070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221438#discussion_r1138256861
X-GitHub-Login: SilverCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -9,7 +9,7 @@ let
>      owner = "dotnet";
>      repo = "runtime";
>      rev = coreclr-version;
> -    sha256 = "sha256-kBYb0Uw1IzDTpsEyd02/5sliVHoLmZdGnpybneV0u7U=";
> +    sha256 = "sha256-5BYOvOMb5cPn9AWVN9G1h1PIHhUuCh1WeeWG/QSbtzU=";

Yeah thats correct.
Pinning it to a tag should solve that problem in the future.
