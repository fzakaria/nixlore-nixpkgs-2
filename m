From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahclient: 7.6.21 -> 8.1.18
Date: Wed, 02 Aug 2023 19:18:39 +0000
Message-ID: <246832.rc1282321725@nixpkgs.nixlore.dev>
In-Reply-To: <246832.patch.3ff313cda176@nixpkgs.nixlore.dev>
References: <246832@nixpkgs.nixlore.dev> <246832.patch.3ff313cda176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246832#discussion_r1282321725
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -1,60 +1,61 @@
> [...]
>      description = "Folding@home client";
>      homepage = "https://foldingathome.org/";
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    license = lib.licenses.unfree;
> +    license = lib.licenses.gpl3;
> +    mainProgram = "fah-client";
>      maintainers = [ lib.maintainers.zimbatm ];
> -    platforms = [ "x86_64-linux" ];

How about leaving this ?
