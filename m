From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yapesdl: init at 0.70.2
Date: Fri, 09 Apr 2021 21:19:41 +0000
Message-ID: <118922.rc610910176@nixpkgs.nixlore.dev>
In-Reply-To: <118922.rc610865793@nixpkgs.nixlore.dev>
References: <118922@nixpkgs.nixlore.dev> <118922.rc610865793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118922#discussion_r610910176
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yapesdl/default.nix b/pkgs/misc/emulators/yapesdl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install --directory $out/bin $out/share/doc/$pname
> +    install yapesdl $out/bin/
> +    install README.SDL $out/share/doc/$pname/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://yape.plus4.net/";

The HTTP**S** site does not exist.
