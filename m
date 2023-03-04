From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocraft: 1.4 -> 2.4
Date: Sat, 04 Mar 2023 00:19:54 +0000
Message-ID: <216874.rc1125160108@nixpkgs.nixlore.dev>
In-Reply-To: <216874.rc1125015531@nixpkgs.nixlore.dev>
References: <216874@nixpkgs.nixlore.dev> <216874.rc1125015531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216874#discussion_r1125160108
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/monocraft/default.nix b/pkgs/data/fonts/monocraft/default.nix
> @@ -1,28 +1,40 @@
> [...]
> +    install -Dm644 -t $out/share/fonts/truetype *.ttf
>      runHook postInstall
>    '';
>  
>    meta = with lib; {
>      description = "A programming font based on the typeface used in Minecraft";
> -    homepage = "https://github.com/IdreesInc/Monocraft";
> +    homepage = repository;

Thanks for the feedback, this should be fixed now :)
