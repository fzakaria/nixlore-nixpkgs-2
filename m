From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireworld: init at unstable-2023-05-09
Date: Wed, 10 May 2023 17:00:49 +0000
Message-ID: <230963.rc1190184659@nixpkgs.nixlore.dev>
In-Reply-To: <230963.rc1190177084@nixpkgs.nixlore.dev>
References: <230963@nixpkgs.nixlore.dev> <230963.rc1190177084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230963#discussion_r1190184659
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wireworld/default.nix b/pkgs/games/wireworld/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    makeWrapper ${love}/bin/love $out/bin/Wireworld \
> +      --add-flags $out/share/games/lovegames/Wireworld.love
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "a fascinating electronics logic puzzles, game. Where you'll learn how to build clocks, diodes, and logic gates";
> +    license = with licenses; [

I would still leave the meta tag because you can filter with it and this is what I got recommended in the nixpkgs matrix channel a while ago.
