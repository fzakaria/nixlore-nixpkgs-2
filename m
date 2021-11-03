From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 14:47:50 +0000
Message-ID: <144141.rc742017486@nixpkgs.nixlore.dev>
In-Reply-To: <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742017486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipit/default.nix b/pkgs/applications/misc/clipit/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Lightweight GTK Clipboard Manager";
> -    inherit (src.meta) homepage;
> +    inherit (src.meta) homepage changelog;

https://github.com/CristianHenzel/ClipIt/releases/tag/45e2ea386d04dbfc411ea370299502450d589d0c

HTTP 404.
