From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.graphql-language-service-cli: init at 3.2.26
Date: Thu, 09 Jun 2022 17:08:56 +0000
Message-ID: <176463.rc893759082@nixpkgs.nixlore.dev>
In-Reply-To: <176463.patch.3db738e71efe@nixpkgs.nixlore.dev>
References: <176463@nixpkgs.nixlore.dev> <176463.patch.3db738e71efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176463#discussion_r893759082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -64226,7 +64262,7 @@ let
>        version = "3.0.2";
>        src = fetchurl {
>          url = "https://registry.npmjs.org/structured-source/-/structured-source-3.0.2.tgz";
> -        sha1 = "dd802425e0f53dc4a6e7aca3752901a1ccda7af5";
> +        sha512 = "Ap7JHfKgmH40SUjumqyKTHYHNZ8GvGQskP34ks0ElHCDEig+bYGpmXVksxPSrgcY9rkJqhVMzfeg5GIpZelfpQ==";

I wonder why so many hashes were changed from `sha1` to `sha512`.
cc @svanderburg
