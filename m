From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kde: unstable-2022-11-26 -> 0.2.2
Date: Fri, 17 Feb 2023 18:09:48 +0000
Message-ID: <215569.rc1110167235@nixpkgs.nixlore.dev>
In-Reply-To: <215569.rc1102004334@nixpkgs.nixlore.dev>
References: <215569@nixpkgs.nixlore.dev> <215569.rc1102004334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215569#discussion_r1110167235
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

Got it, my bad. Thanks.
