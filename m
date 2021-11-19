From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgcleaner: Remove deprecated package.
Date: Fri, 19 Nov 2021 20:00:16 +0000
Message-ID: <146452.rc753490802@nixpkgs.nixlore.dev>
In-Reply-To: <146452.patch.50bbc006ba78@nixpkgs.nixlore.dev>
References: <146452@nixpkgs.nixlore.dev> <146452.patch.50bbc006ba78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146452#discussion_r753490802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -892,6 +892,7 @@ mapAliases ({
>    stanchion = throw "Stanchion was part of riak-cs which is not maintained anymore"; # added 2020-10-14
>    stumpwm-git = throw "stumpwm-git has been broken for a long time and lispPackages.stumpwm follows Quicklisp that is close to git version"; # added 2021-05-09
>    surf-webkit2 = surf; # added 2017-04-02
> +  svgcleaner = throw "svgcleaner has been removed."; # added 2021-11-17

The message should contain a reason like it is abandoned or broken or similar.
