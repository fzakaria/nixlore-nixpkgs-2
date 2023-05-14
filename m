From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Sun, 14 May 2023 18:46:44 +0000
Message-ID: <229551.rc1193192136@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1193192136
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = pname;
> +      icon = "${placeholder "out"}/icon.png";

Is this better than simply `icon = pname`?
