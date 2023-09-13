From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Wed, 13 Sep 2023 17:40:44 +0000
Message-ID: <242480.rc1324858993@nixpkgs.nixlore.dev>
In-Reply-To: <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1324858993
X-GitHub-Login: TheBrainScrambler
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

This is the package for the assets, and the assets' license is cc-by-nc-20. So why mit ?
Also I don't see the point of the comment, it's clear that this is the package for the assets, so if the license is just set to cc-by-nc-20 it's clear what the assets' license it
