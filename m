From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitch: fix nerdfont icons
Date: Tue, 06 Jun 2023 15:20:42 +0000
Message-ID: <235775.rc1219847005@nixpkgs.nixlore.dev>
In-Reply-To: <235775.patch.62b096f70533@nixpkgs.nixlore.dev>
References: <235775@nixpkgs.nixlore.dev> <235775.patch.62b096f70533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235775#discussion_r1219847005
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nitch/default.nix b/pkgs/tools/misc/nitch/default.nix
> @@ -4,8 +4,8 @@ nimPackages.buildNimPackage rec {
>    version = "0.1.6";
>    nimBinOnly = true;
>    src = fetchFromGitHub {
> -    owner = "unxsh";
> -    repo = "nitch";
> +    owner = "ssleert";
> +    repo = pname;

```suggestion
    repo = "nitch";
```
