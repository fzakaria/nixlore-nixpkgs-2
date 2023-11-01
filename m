From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Wed, 01 Nov 2023 12:58:55 +0000
Message-ID: <247713.rc1378768410@nixpkgs.nixlore.dev>
In-Reply-To: <247713.r1708169197@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.r1708169197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1378768410
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41758,4 +41758,6 @@ with pkgs;
>    gitrs = callPackage ../tools/misc/gitrs { };
>  
>    wttrbar = callPackage ../applications/misc/wttrbar { };
> +
> +  tidgi = callPackage ../applications/misc/tidgi { };

New packages are usually put in pkgs/by-name. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
