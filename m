From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plujain-ramp: init at v1.1.3
Date: Sun, 06 Sep 2020 16:51:45 +0000
Message-ID: <97140.rc484091490@nixpkgs.nixlore.dev>
In-Reply-To: <97140.patch.0e5bad71c805@nixpkgs.nixlore.dev>
References: <97140@nixpkgs.nixlore.dev> <97140.patch.0e5bad71c805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97140#discussion_r484091490
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27840,4 +27840,6 @@ in
>    navidrome = callPackage ../servers/misc/navidrome {};
>  
>    zettlr = callPackage ../applications/misc/zettlr { };
> +
> +  plujain-ramp = callPackage ../applications/audio/plujain-ramp {};

The packages are in alphabetical order, kind of.
And they are in sections, sort of...
