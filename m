From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.musescore-downloader: use buildNpmPackage
Date: Sun, 03 Sep 2023 00:38:53 +0000
Message-ID: <250250.rc1314046503@nixpkgs.nixlore.dev>
In-Reply-To: <250250.patch.df688627b5fa@nixpkgs.nixlore.dev>
References: <250250@nixpkgs.nixlore.dev> <250250.patch.df688627b5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250250#discussion_r1314046503
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -79,6 +79,7 @@ mapAliases {
>    markdownlint-cli = pkgs.markdownlint-cli; # added 2023-07-29
>    inherit (pkgs) markdownlint-cli2; # added 2023-08-22
>    mdctl-cli = self."@medable/mdctl-cli"; # added 2023-08-21
> +  musescore-downloader = pkgs.dl-librescore; # aded 2023-08-19

```suggestion
  musescore-downloader = pkgs.dl-librescore; # added 2023-08-19
```
