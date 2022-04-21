From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Thu, 21 Apr 2022 17:10:13 +0000
Message-ID: <169579.rc855409599@nixpkgs.nixlore.dev>
In-Reply-To: <169579.patch.912582db1593@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev> <169579.patch.912582db1593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#discussion_r855409599
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -38,15 +38,16 @@
>  , CoreSymbolication
>  , OpenGL
>  , noSplash ? false
> +, swVersPatch ? ./sw_vers.patch

This is a bit unusual
