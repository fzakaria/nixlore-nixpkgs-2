From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Fri, 11 Dec 2020 23:41:31 +0000
Message-ID: <106454.rc541419715@nixpkgs.nixlore.dev>
In-Reply-To: <106454.r550647470@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.r550647470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r541419715
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/generic.nix b/pkgs/applications/networking/cluster/nomad/generic.nix
> @@ -13,22 +19,25 @@ buildGoPackage rec {
> [...]
> -      ++ stdenv.lib.optional stdenv.isLinux "nonvidia";
> -    tagsString = stdenv.lib.concatStringsSep " " tags;
> -  in ''
> -    export buildFlagsArray=(
> -      -tags="${tagsString}"
> -    )
> - '';
> +  preBuild =

I hate to be _that_ person but could you undo the formatting changes?
