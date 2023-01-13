From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow overriding common.nix
Date: Fri, 13 Jan 2023 02:38:22 +0000
Message-ID: <210325.rc1068862902@nixpkgs.nixlore.dev>
In-Reply-To: <210325.patch.97c335216ddd@nixpkgs.nixlore.dev>
References: <210325@nixpkgs.nixlore.dev> <210325.patch.97c335216ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325#discussion_r1068862902
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -37,7 +37,6 @@
>  , profilingLibraries ? false
>  , withGd ? false
>  , withLibcrypt ? false
> -, meta

this is used in locales.nix and info.nix, restore it for now with the default value of {} and i'll think of a nicer glibc expr later
