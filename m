From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 14:56:44 +0000
Message-ID: <144141.rc742027508@nixpkgs.nixlore.dev>
In-Reply-To: <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742027508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -92,7 +92,7 @@ let
>      # nixpkgs.nodePackages
>      passthru.updateScript = import ./update.nix {
>        inherit lib;
> -      inherit (src.meta) homepage;
> +      inherit (src.meta) homepage changelog;

Not sure the update script needs the changelog.
