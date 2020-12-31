From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 17:04:29 +0000
Message-ID: <108022.rc550562604@nixpkgs.nixlore.dev>
In-Reply-To: <108022.rc550558927@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.rc550558927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550562604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26275,6 +26275,7 @@ in
>    space-orbit = callPackage ../games/space-orbit { };
>  
>    spring = callPackage ../games/spring {
> +    asciidoc = asciidoc-full;

Please move this to another PR.
