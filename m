From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 13:56:22 +0000
Message-ID: <138080.rc713969844@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713919884@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713919884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713969844
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -0,0 +1,227 @@
> [...]
> +      install profile $out/profile
> +    '';
> +
> +    solutions = {
> +      openssl = {
> +        fix = {
> +          aliases = true;
> +        };

Ditto on tests.
