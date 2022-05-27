From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 2.2.7 -> 3.0, unvendor libs
Date: Fri, 27 May 2022 02:54:50 +0000
Message-ID: <173370.rc883232093@nixpkgs.nixlore.dev>
In-Reply-To: <173370.patch.891df4eec98d@nixpkgs.nixlore.dev>
References: <173370@nixpkgs.nixlore.dev> <173370.patch.891df4eec98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173370#discussion_r883232093
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
> @@ -14,21 +17,24 @@
> [...]
>  , pam
>  , perl
> +, python3
>  , which
>  , xkbcomp
>  , xkeyboard_config
>  , xorg
> +, xterm

This doesn't actually need to be a `buildInput`.
