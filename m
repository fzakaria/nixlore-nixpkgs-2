From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glab: 1.22.0 -> 1.23.0, switch to new upstream
Date: Wed, 30 Nov 2022 14:20:10 +0000
Message-ID: <203337.rc1036029213@nixpkgs.nixlore.dev>
In-Reply-To: <203337.patch.1c06ea5a40db@nixpkgs.nixlore.dev>
References: <203337@nixpkgs.nixlore.dev> <203337.patch.1c06ea5a40db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203337#discussion_r1036029213
X-GitHub-Login: ncfavier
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
    description = "Open-source GitLab command line (CLI) tool";
```

For easier searching (alternatively, use the repo's description: "A GitLab CLI tool bringing GitLab to your command line")
