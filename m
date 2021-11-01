From: "r3dl3g" <r3dl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Mon, 01 Nov 2021 20:44:03 +0000
Message-ID: <142407.rc740517507@nixpkgs.nixlore.dev>
In-Reply-To: <142407.rc740487390@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.rc740487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r740517507
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -639,4 +639,92 @@ rec {
>      };
>    };
>  
> +  ivyde = buildEclipsePlugin rec {
> +    name = "ivyde-${version}";

This was my very first pull request for nixos and I simply copied from existing plugins. All existing plugins use that way for the name, so I believe it's the only way to do so.
