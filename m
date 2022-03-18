From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: 3.38.0 -> 3.38.1
Date: Fri, 18 Mar 2022 10:43:37 +0000
Message-ID: <164381.rc829884614@nixpkgs.nixlore.dev>
In-Reply-To: <164381.patch.a42cb5d56101@nixpkgs.nixlore.dev>
References: <164381@nixpkgs.nixlore.dev> <164381.patch.a42cb5d56101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164381#discussion_r829884614
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -85,6 +86,7 @@ stdenv.mkDerivation rec {
>  
>    passthru.tests = {
>      inherit (python3Packages) sqlalchemy;
> +    inherit sqldiff sqlite-analyzer;

Good idea!
