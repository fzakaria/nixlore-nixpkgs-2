From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.standard: init at 17.1.0
Date: Sun, 10 Sep 2023 11:40:27 +0000
Message-ID: <253625.rc1320753700@nixpkgs.nixlore.dev>
In-Reply-To: <253625.patch.772e7f4dfb37@nixpkgs.nixlore.dev>
References: <253625@nixpkgs.nixlore.dev> <253625.patch.772e7f4dfb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253625#discussion_r1320753700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -116,5 +116,6 @@ mapAliases {
>    inherit (pkgs) write-good; # added 2023-08-20
>    inherit (pkgs) yaml-language-server; # added 2023-09-05
>    inherit (pkgs) yo; # added 2023-08-20
> +  inherit (pkgs) standard; # added 2023-09-10

No need for this if `nodePackages.standard` never existed.
```suggestion
```
