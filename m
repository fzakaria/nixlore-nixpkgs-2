From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 15:45:36 +0000
Message-ID: <144141.rc742078430@nixpkgs.nixlore.dev>
In-Reply-To: <144141.rc742017486@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.rc742017486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742078430
X-GitHub-Login: Synthetica9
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

we should just be fetching from the tag here
