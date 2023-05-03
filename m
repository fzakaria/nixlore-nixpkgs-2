From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:30:07 +0000
Message-ID: <229551.rc1184361490@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184361490
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  meta = with lib; {
> +    description = "Unofficial Thunderstore mod manager";
> +    homepage = "https://github.com/ebkr/r2modmanPlus";
> +    changelog = "https://github.com/ebkr/r2modmanPlus/releases";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aidalgol ];
> +    inherit (electron.meta) platforms;
> +    mainProgram = "r2modman";

Might as well use `execName` here too (though if it's the same as `pname` it's not strictly necessary)
