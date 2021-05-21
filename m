From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Fri, 21 May 2021 22:29:58 +0000
Message-ID: <123930.rc637267143@nixpkgs.nixlore.dev>
In-Reply-To: <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637267143
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -183,8 +177,8 @@ stdenv.mkDerivation rec {
>        https://community.ardour.org/donate
>      '';
>      homepage = "https://ardour.org/";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl2;

Just for reference, I was originally asked to amend this [here](https://github.com/NixOS/nixpkgs/pull/115121#issuecomment-790912722) due to `gpl2` being deprecated.
