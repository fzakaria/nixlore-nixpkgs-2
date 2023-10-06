From: "rexxDigital" <rexxDigital@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactphysics3d: init at 0.9.0
Date: Fri, 06 Oct 2023 06:40:40 +0000
Message-ID: <258555.rc1348304445@nixpkgs.nixlore.dev>
In-Reply-To: <258555.rc1347645806@nixpkgs.nixlore.dev>
References: <258555@nixpkgs.nixlore.dev> <258555.rc1347645806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258555#discussion_r1348304445
X-GitHub-Login: rexxDigital
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/reactphysics3d/default.nix b/pkgs/development/libraries/reactphysics3d/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {

> since you switched to the `finalAttrs` idiom, rather than using a let-expression, I'd suggest just using `rev = "v${finalAttrs.version}";`

Will do, asked in discord didnt get an answer so i just put it in here to see what people would say!
