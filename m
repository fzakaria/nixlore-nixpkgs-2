From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstable-updater.nix now understands a branch argument
Date: Wed, 16 Jun 2021 23:24:06 +0000
Message-ID: <119610.rc653118242@nixpkgs.nixlore.dev>
In-Reply-To: <119610.patch.6c876bac617b@nixpkgs.nixlore.dev>
References: <119610@nixpkgs.nixlore.dev> <119610.patch.6c876bac617b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119610#discussion_r653118242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -25,7 +27,9 @@ let
>  
>      # Get info about HEAD from a shallow git clone
>      tmpdir="$(${coreutils}/bin/mktemp -d)"
> -    ${git}/bin/git clone --bare --depth=1 "$url" "$tmpdir"
> +    ${git}/bin/git clone --bare --depth=1 --single-branch \

--single-branch is the only thing that prevents me from merging this.
