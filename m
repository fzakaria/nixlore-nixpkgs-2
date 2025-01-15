From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 14:18:15 +0000
Message-ID: <234651.rc1916727698@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1916727698
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -194,6 +194,115 @@ let
>          expected = true;
>        };
>      };
> +
> +  test-extendMkDerivation =

Are you able to run these tests? Since they're not wired into `tests` at the top of this file, I don't see a way to run them.

I'm trying to run them using `nix-build -A tests.overriding`.
