From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reveal-md: init at 5.2.0
Date: Wed, 10 Nov 2021 20:18:59 +0000
Message-ID: <144918.rc746955242@nixpkgs.nixlore.dev>
In-Reply-To: <144918.patch.5bb83d04eca6@nixpkgs.nixlore.dev>
References: <144918@nixpkgs.nixlore.dev> <144918.patch.5bb83d04eca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144918#discussion_r746955242
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -237,6 +237,7 @@
>  , "redoc-cli"
>  , "remod-cli"
>  , "reveal.js"
> +, "reveal-md"

you will probably want to add `inherit (nodePackages) reveal-md;` to `pkgs/top-level/all-packages.nix` for this to be easy-to-find
