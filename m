From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 13:12:49 +0000
Message-ID: <170583.rc859781436@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859731800@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859731800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859781436
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -251,6 +251,21 @@ runTests {
> [...]
>    };
>  
> +  testMkShellVars = {
> +    expr = ''
> +      ${mkShellVars {
> +        STRing01 = "just a 'string'";
> +        _array_ = [ "of" "strings" ];
> +        assoc."with some" = "strings";

It does!
