From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unused bindings
Date: Thu, 09 Dec 2021 18:29:09 +0000
Message-ID: <149892.rc766050230@nixpkgs.nixlore.dev>
In-Reply-To: <149892.patch.a243bd619d33@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev> <149892.patch.a243bd619d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892#discussion_r766050230
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -33,11 +33,6 @@ makeScope newScope (self:
>        inherit computeRequiredOctavePackages;
>      };
>  
> -    wrapOctave = callPackage ../development/interpreters/octave/wrap-octave.nix {
> -      inherit octave;
> -      inherit (pkgs) makeSetupHook makeWrapper;
> -    };

I think you need some way to track public API, which must not be removed.
