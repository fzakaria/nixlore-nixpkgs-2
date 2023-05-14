From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:04:54 +0000
Message-ID: <186484.rc1193143882@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.8f72d38b55e5@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.8f72d38b55e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1193143882
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40157,6 +40159,10 @@ with pkgs;
>      stdenv = crossLibcStdenv;
>    };
>  
> +  serenitylibc = callPackage ../os-specific/serenity/libc.nix {

Shouldn't this be serenitylibcCross, and we also have a serenitylibc package without an overridden stdenv, like every other libc?
