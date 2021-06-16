From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 08:33:07 +0000
Message-ID: <126894.rc652471752@nixpkgs.nixlore.dev>
In-Reply-To: <126894.rc652277075@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.rc652277075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652471752
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
> @@ -6,10 +6,11 @@
>  # files.
>  
>  stdenv.mkDerivation rec {
> -  name = "autoconf-2.71";
> +  pname = "autoconf";

so the main goal is to only have "small" changes, that have big impact merged on `staging`? and try to have the rest merged into `master`
