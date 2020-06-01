From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node packages include peer dependencies
Date: Mon, 01 Jun 2020 19:27:29 +0000
Message-ID: <89269.rc433441294@nixpkgs.nixlore.dev>
In-Reply-To: <89269.patch.a4e6627786eb@nixpkgs.nixlore.dev>
References: <89269@nixpkgs.nixlore.dev> <89269.patch.a4e6627786eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89269#discussion_r433441294
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -40949,6 +41076,15 @@ let
>          sha1 = "77b005e32d1bfc96e560fedd5d7eedcf120f87e3";
>        };
>      };
> +    "sodium-2.0.3" = {

this will need libsodium, but the same as above applies :).
