From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.23.0 -> 0.23.2
Date: Mon, 13 Feb 2023 10:19:25 +0000
Message-ID: <216140.rc1104255529@nixpkgs.nixlore.dev>
In-Reply-To: <216140.patch.60838304dd8f@nixpkgs.nixlore.dev>
References: <216140@nixpkgs.nixlore.dev> <216140.patch.60838304dd8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216140#discussion_r1104255529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -42,24 +45,43 @@ let
> [...]
>      forceShare = [ "dummy" ];
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
>      # Downloaded jars differ by platform
>      outputHash = {
> -      x86_64-linux = "sha256-ANiNDdTuCuDEH5zUPsrVF6Uegdq3zVsMv+uMtYRX0jE=";
> +      x86_64-linux = "sha256-9DHykkvazVBN2kfw1Pbejizk/R18v5w8lRBHZ4aXL5Q=";
>        aarch64-linux = "sha256-V9zn4v/ZeLELAwFJ5y7OVAeJwZp4DmHm4KWxE6KpwGs=";

whoops forgot to update the hash, will do that in a minute :)
