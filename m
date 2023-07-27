From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Thu, 27 Jul 2023 21:48:43 +0000
Message-ID: <245442.rc1276852415@nixpkgs.nixlore.dev>
In-Reply-To: <245442.patch.8d6e88d6656f@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev> <245442.patch.8d6e88d6656f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#discussion_r1276852415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -17,34 +20,48 @@
> [...]
>    meta = with lib; {
> -    description = "Secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services.";
> +    description = "A secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services";
>      homepage = "https://github.com/git-ecosystem/git-credential-manager";
>      license = with licenses; [ mit ];
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ _999eagle ];
> +    longDescription = ''

longDescription is normally placed directly under description
