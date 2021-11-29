From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add override for newer version
Date: Mon, 29 Nov 2021 12:54:42 +0000
Message-ID: <147780.rc758334687@nixpkgs.nixlore.dev>
In-Reply-To: <147780.rc757960511@nixpkgs.nixlore.dev>
References: <147780@nixpkgs.nixlore.dev> <147780.rc757960511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147780#discussion_r758334687
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -18383,7 +18383,6 @@ self: {
>         ];
>         description = "Shell script analysis tool";
>         license = lib.licenses.gpl3Only;
> -       hydraPlatforms = lib.platforms.none;

`doDistribute` doesn't affect the source, just the evaluation result, what exactly did not work? Changes in `hackage-packages.nix` will be rolled back.
