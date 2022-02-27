From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 27 Feb 2022 11:11:37 +0000
Message-ID: <133431.rc815424200@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc783027402@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc783027402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r815424200
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation {
>      inherit sha256;
>    };
>  
> -  patches = optional crossBuildTools ./cross-tools-flags.patch;
> +  patches = patches ++ (optional crossBuildTools ./cross-tools-flags.patch);

Fixed locally, change will be part of my next push.
