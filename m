From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Mon, 01 Nov 2021 19:53:34 +0000
Message-ID: <142407.rc740487390@nixpkgs.nixlore.dev>
In-Reply-To: <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r740487390
X-GitHub-Login: SuperSandro2000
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

Does buildEclipsePlugin not accept pname + version?
