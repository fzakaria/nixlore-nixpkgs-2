From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entt: init at 3.5.2
Date: Wed, 25 Nov 2020 02:07:15 +0000
Message-ID: <102036.rc530061153@nixpkgs.nixlore.dev>
In-Reply-To: <102036.patch.5a17b0759e20@nixpkgs.nixlore.dev>
References: <102036@nixpkgs.nixlore.dev> <102036.patch.5a17b0759e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102036#discussion_r530061153
X-GitHub-Login: SuperSandro2000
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

Can you please add platforms.
