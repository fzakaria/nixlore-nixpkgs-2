From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Thu, 14 Sep 2023 14:03:09 +0000
Message-ID: <242480.rc1326005011@nixpkgs.nixlore.dev>
In-Reply-To: <242480.rc1324816060@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.rc1324816060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1326005011
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starruler2/default.nix b/pkgs/games/starruler2/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    installPhase = ''
> +      game="$out/share/games/starruler2"
> +      mkdir -p "$out/bin"
> +
> +      cp -r "${data}/share" "$out/share"
> +      chmod -R u+w "$out/share"
> +
> +      ${

Done.
