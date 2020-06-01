From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node packages include peer dependencies
Date: Mon, 01 Jun 2020 19:20:33 +0000
Message-ID: <89269.rc433437980@nixpkgs.nixlore.dev>
In-Reply-To: <89269.patch.a4e6627786eb@nixpkgs.nixlore.dev>
References: <89269@nixpkgs.nixlore.dev> <89269.patch.a4e6627786eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89269#discussion_r433437980
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -1363,6 +1363,24 @@ let
>          sha1 = "cbc4b9a68981bf0b501ccd06a9058acd65309bf7";
>        };
>      };
> +    "@discordjs/opus-0.1.0" = {

this is probably breaking without the native opus lib in the inputs. But we can keep it like so until someone actually wants to use it :)
