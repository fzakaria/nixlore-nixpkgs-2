From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210802_47e96bb -> pre20210830_50a3586
Date: Tue, 31 Aug 2021 13:15:07 +0000
Message-ID: <136271.rc699311100@nixpkgs.nixlore.dev>
In-Reply-To: <136271.patch.cb9dfc050be9@nixpkgs.nixlore.dev>
References: <136271@nixpkgs.nixlore.dev> <136271.patch.cb9dfc050be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136271#discussion_r699311100
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -232,15 +232,21 @@ in rec {
> [...]
>      pname = "nix";
>      version = "2.4${suffix}";
> -    suffix = "pre20210802_47e96bb";
> +    suffix = "pre20210831_${lib.substring 0 7 src.rev}";
>  
>      src = fetchFromGitHub {
> -      owner = "NixOS";
> +      owner = "hercules-ci";

Perhaps just a leftover from testing ?
