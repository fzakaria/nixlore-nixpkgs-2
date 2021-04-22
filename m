From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: deduplicate by using haskellPackages
Date: Thu, 22 Apr 2021 18:49:02 +0000
Message-ID: <120237.rc618656988@nixpkgs.nixlore.dev>
In-Reply-To: <120237.rc618650637@nixpkgs.nixlore.dev>
References: <120237@nixpkgs.nixlore.dev> <120237.rc618650637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120237#discussion_r618656988
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -284615,7 +284615,6 @@ self: {
>         description = "Tunneling program over websocket protocol";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;
> -       broken = true;

Targeting haskell-updates now.
