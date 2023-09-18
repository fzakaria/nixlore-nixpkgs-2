From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: use finalAttrs in all packages I maintain
Date: Mon, 18 Sep 2023 18:15:50 +0000
Message-ID: <255902.rc1329113243@nixpkgs.nixlore.dev>
In-Reply-To: <255902.patch.a0913132c49d@nixpkgs.nixlore.dev>
References: <255902@nixpkgs.nixlore.dev> <255902.patch.a0913132c49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255902#discussion_r1329113243
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -105,18 +102,16 @@ let
>      inherit lib stdenv fetchurl newScope;
>      octave = self;
>    };
> -
>    wrapOctave = callPackage ./wrap-octave.nix {

Eval fails because self is used here.
