From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Wed, 13 Sep 2023 19:16:33 +0000
Message-ID: <242480.rc1324959954@nixpkgs.nixlore.dev>
In-Reply-To: <242480.rc1324858993@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.rc1324858993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1324959954
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starruler2/data.nix b/pkgs/games/starruler2/data.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A massive-scale 4X/RTS game set in space -- data files";
> +    homepage = "https://github.com/OpenSRProject/OpenStarRuler-Data";
> +    license = with licenses; [mit cc-by-nc-20]; # Art assets are licensed as CC-BY-NC 2.0.

This is the entire game, not just the art assets. It includes the game code, sound effects, etc. See the comment above about how the game is implemented as a mod.
