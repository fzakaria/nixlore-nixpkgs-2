From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 5.6.1 -> 5.7.0
Date: Sun, 07 Feb 2021 16:38:22 +0000
Message-ID: <112286.rc571643865@nixpkgs.nixlore.dev>
In-Reply-To: <112286.rc571638967@nixpkgs.nixlore.dev>
References: <112286@nixpkgs.nixlore.dev> <112286.rc571638967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112286#discussion_r571643865
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -13,24 +13,15 @@
> [...]
> -    sha256 = "Frd5mex+fyFXqh0Eyh3kojccqBUOBW0klR0MWJZvKoM=";
> +    sha256 = "jW3QlP7Mu41uzEE0DsFqZfq6yC7UQVAj9tfBwjkOovM=";
>    };
>  
> -  patches = [
> -    # Fixing an upstream regression in treating cmake prefix directories:
> -    # https://github.com/LLNL/sundials/pull/58
> -    (fetchpatch {

Done!
