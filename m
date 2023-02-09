From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kde: unstable-2022-11-26 -> 0.2.2
Date: Thu, 09 Feb 2023 20:46:26 +0000
Message-ID: <215569.rc1102004334@nixpkgs.nixlore.dev>
In-Reply-To: <215569.patch.220be6650e7d@nixpkgs.nixlore.dev>
References: <215569@nixpkgs.nixlore.dev> <215569.patch.220be6650e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215569#discussion_r1102004334
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -1,24 +1,47 @@
>  { lib
>  , stdenvNoCC
>  , fetchFromGitHub
> +, flavour ? [ "frappe" ]

Weird minor problem, this should be named `flavours`, but if I call it that, then trying to refer to it in the installPhase instead refers to the packages `flavours`.
