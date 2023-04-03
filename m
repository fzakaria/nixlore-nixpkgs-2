From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: 0.14.0 -> 0.14.3
Date: Mon, 03 Apr 2023 10:29:34 +0000
Message-ID: <224425.rc1155780040@nixpkgs.nixlore.dev>
In-Reply-To: <224425.patch.1fd08a866e6c@nixpkgs.nixlore.dev>
References: <224425@nixpkgs.nixlore.dev> <224425.patch.1fd08a866e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224425#discussion_r1155780040
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -15,13 +16,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "sherlock";
> -  version = "0.14.0";
> +  version = "0.14.3";

Could you change to `0.14.1` ?
It seems it *was* `0.14.3` but it is that version.
https://github.com/sherlock-project/sherlock/compare/ab2f678..1ffcaa5#diff-30cfd77c3faaddd8cf5b5d2a4d8f3bbe9dc265ba5eebcc0cb2be3494ec02f992L31
