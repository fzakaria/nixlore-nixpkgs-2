From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 07:36:16 +0000
Message-ID: <133542.rc1452010916@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc689795618@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc689795618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452010916
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32563,7 +32565,9 @@ with pkgs;
>  
>    linkchecker = callPackage ../tools/networking/linkchecker { };
>  
> -  tomb = callPackage ../os-specific/linux/tomb {};
> +  tomb = callPackage ../os-specific/linux/tomb {
> +    pinentry = pinentry-curses;

See https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688935084.
