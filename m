From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glab: 1.22.0 -> 1.23.0, switch to new upstream
Date: Wed, 30 Nov 2022 15:17:53 +0000
Message-ID: <203337.rc1036103466@nixpkgs.nixlore.dev>
In-Reply-To: <203337.rc1036029213@nixpkgs.nixlore.dev>
References: <203337@nixpkgs.nixlore.dev> <203337.rc1036029213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203337#discussion_r1036103466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
> @@ -34,7 +36,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    description = "An open-source GitLab command line tool";
> +    description = "Open-source GitLab command line tool";

```suggestion
    description = "GitLab CLI tool bringing GitLab to your command line";
```
