From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: add toDhall
Date: Fri, 26 Mar 2021 16:20:27 +0000
Message-ID: <117672.rc602425563@nixpkgs.nixlore.dev>
In-Reply-To: <117672.rc602206498@nixpkgs.nixlore.dev>
References: <117672@nixpkgs.nixlore.dev> <117672.rc602206498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117672#discussion_r602425563
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -307,4 +307,30 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  /* Translate a simple Nix expression to Dhall notation.
> +   * Note that integers are translated to Integer and never
> +   * the Natural type.
> +  */
> +  toDhall = x:

That a good idea, we may want an option to convert integers to `Natural`.
