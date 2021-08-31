From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210802_47e96bb -> pre20210830_50a3586
Date: Tue, 31 Aug 2021 13:16:11 +0000
Message-ID: <136271.rc699312044@nixpkgs.nixlore.dev>
In-Reply-To: <136271.rc699311100@nixpkgs.nixlore.dev>
References: <136271@nixpkgs.nixlore.dev> <136271.rc699311100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136271#discussion_r699312044
X-GitHub-Login: roberth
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

It's an unmerged PR. This is actually a draft PR now.
