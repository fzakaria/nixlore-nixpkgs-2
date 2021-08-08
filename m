From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sun, 08 Aug 2021 17:10:15 +0000
Message-ID: <132974.rc684803507@nixpkgs.nixlore.dev>
In-Reply-To: <132974.rc684798618@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev> <132974.rc684798618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974#discussion_r684803507
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -0,0 +1,79 @@
> [...]
> +        };
> +
> +        default = { };
> +
> +        example = literalExample ''
> +          {
> +            general = {
> +              dbpath = "/tmp/isso-comments.db";

Added `StateDirectory` and point example path to that directory.
