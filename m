From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawPlugins: init
Date: Fri, 05 Jun 2020 22:37:05 +0000
Message-ID: <89547.rc436194305@nixpkgs.nixlore.dev>
In-Reply-To: <89547.patch.374b09940c63@nixpkgs.nixlore.dev>
References: <89547@nixpkgs.nixlore.dev> <89547.patch.374b09940c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89547#discussion_r436194305
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14459,6 +14455,8 @@ in
>  
>    lv2 = callPackage ../development/libraries/audio/lv2 { };
>  
> +  dawPlugins = callPackage ./daw-plugins.nix { };

I think this should be `recurseIntoAttrs (callPackages …)`.
