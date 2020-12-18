From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entt: init at 3.5.2
Date: Fri, 18 Dec 2020 10:17:33 +0000
Message-ID: <102036.rc545735341@nixpkgs.nixlore.dev>
In-Reply-To: <102036.rc530061153@nixpkgs.nixlore.dev>
References: <102036@nixpkgs.nixlore.dev> <102036.rc530061153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102036#discussion_r545735341
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/entt/default.nix b/pkgs/development/libraries/entt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/skypjack/entt";
> +    description = "A header-only, tiny and easy to use library for game programming and much more written in modern C++";
> +    maintainers = with maintainers; [ twey ];
> +    license = licenses.mit;

No platforms specified means I guess all platforms should be supported.
