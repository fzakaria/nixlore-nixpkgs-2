From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 16 Aug 2021 19:18:28 +0000
Message-ID: <133542.rc689795618@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.a270c43ea1a8@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.a270c43ea1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r689795618
X-GitHub-Login: Ma27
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

Do you know if using a single pinentry flavor is actually fine here (AFAIU these packages got the full package before).
