From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openems: fix eval
Date: Sun, 12 Sep 2021 13:01:32 +0000
Message-ID: <137521.rc706834692@nixpkgs.nixlore.dev>
In-Reply-To: <137521.patch.e4a49641ae4e@nixpkgs.nixlore.dev>
References: <137521@nixpkgs.nixlore.dev> <137521.patch.e4a49641ae4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137521#discussion_r706834692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31177,7 +31177,9 @@ with pkgs;
>  
>    ngspice = callPackage ../applications/science/electronics/ngspice { };
>  
> -  openems = callPackage ../applications/science/electronics/openems { };
> +  openems = callPackage ../applications/science/electronics/openems {
> +    qcsxcad = libsForQt5.qcsxcad;

qcsxcad is an alias to libsForQt5.qcsxcad. Not sure how this went past ofborg.
