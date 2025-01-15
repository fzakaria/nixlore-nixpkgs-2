From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 14:19:47 +0000
Message-ID: <234651.rc1916730800@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916727698@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916727698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1916730800
X-GitHub-Login: ShamrockLee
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

Oops! I forgot to add it to the `tests =` line.
