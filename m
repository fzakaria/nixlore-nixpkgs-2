From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Tue, 04 Jul 2023 16:03:37 +0000
Message-ID: <237651.rc1252195883@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1251613651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1251613651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1252195883
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --run 'mkdir -p $_dir/{mods,backup}' \
> +      --run 'cd $_dir' \
> +      --append-flags "-jar $out/share/java/modman.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Sure! :) I'm adding `platforms.all` since it's Java, but feel free to correct if that's wrong.
