From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sat, 02 Jan 2021 04:05:27 +0000
Message-ID: <107784.rc550840024@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r550840024
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -97,31 +130,16 @@ let
>  
>          dontStrip = true;
>  
> -        # copy-paste openjdk's preFixup
>          preFixup = ''
> +          # copy-paste openjdk's preFixup

this change seems unnecessary?
