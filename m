From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: 3.8.6 -> 3.9.2
Date: Tue, 20 Jun 2023 16:52:52 +0000
Message-ID: <238746.rc1235544147@nixpkgs.nixlore.dev>
In-Reply-To: <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev> <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746#discussion_r1235544147
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/exhibitor/default.nix b/pkgs/servers/exhibitor/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "07vikhkldxy51jbpy3jgva6wz75jksch6bjd6dqkagfgqd6baw45";
>      rev = "5fcdb411d06e8638c2380f7acb72a8a6909739cd";
>    };
> -  mavenDependenciesSha256 = "00r69n9hwvrn5cbhxklx7w00sjmqvcxs7gvhbm150ggy7bc865qv";
> +  mavenDependenciesSha256 = "sha256-oGd8PFF1Z9BElNsgqbC/llQm8j/T+T01VwvSw3tTU0E=";

@wegank From https://github.com/soabase/exhibitor:

> This repository has been archived by the owner on Apr 23, 2020. It is now read-only.

That's three years ago. Is that something that would be removed eventually? There's a whole service that depends on this in NixOS, though, if I understand this correctly: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/exhibitor.nix#L382
