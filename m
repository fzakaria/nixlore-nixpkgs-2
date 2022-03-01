From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa.drivers: Convert hard links to symlinks
Date: Tue, 01 Mar 2022 00:19:25 +0000
Message-ID: <160267.rc816352730@nixpkgs.nixlore.dev>
In-Reply-To: <160267.rc816344923@nixpkgs.nixlore.dev>
References: <160267@nixpkgs.nixlore.dev> <160267.rc816344923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160267#discussion_r816352730
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -235,7 +235,7 @@ self = stdenv.mkDerivation {
>      done
>  
>      # NAR doesn't support hard links, so convert them to symlinks.
> -    ${jdupes}/bin/jdupes -Hlr "$drivers"
> +    ${jdupes}/bin/jdupes --hard-links --link-soft --recurse "$drivers"

I don't get what you mean.  This diff only converted short options to the same long ones.
