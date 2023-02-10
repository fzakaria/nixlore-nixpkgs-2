From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kde: unstable-2022-11-26 -> 0.2.2
Date: Fri, 10 Feb 2023 01:35:12 +0000
Message-ID: <215569.rc1102189035@nixpkgs.nixlore.dev>
In-Reply-To: <215569.rc1102004334@nixpkgs.nixlore.dev>
References: <215569@nixpkgs.nixlore.dev> <215569.rc1102004334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215569#discussion_r1102189035
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -1,24 +1,47 @@
>  { lib
>  , stdenvNoCC
>  , fetchFromGitHub
> +, flavour ? [ "frappe" ]

That's how callPackage works.
