From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: clean up
Date: Wed, 28 Sep 2022 20:24:31 +0000
Message-ID: <193132.rc982829596@nixpkgs.nixlore.dev>
In-Reply-To: <193132.patch.048e15d70d03@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev> <193132.patch.048e15d70d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132#discussion_r982829596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -33,11 +31,6 @@ makeScope newScope (self:
>        inherit computeRequiredOctavePackages;
>      };
>  
> -    wrapOctave = callPackage ../development/interpreters/octave/wrap-octave.nix {

The file stil exists
