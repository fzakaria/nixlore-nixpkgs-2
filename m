From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Wed, 19 Jul 2023 09:55:19 +0000
Message-ID: <244135.rc1267847336@nixpkgs.nixlore.dev>
In-Reply-To: <244135.patch.d9c4b673b6b6@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev> <244135.patch.d9c4b673b6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#discussion_r1267847336
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -27,14 +27,14 @@
>  
>  buildPythonPackage rec {
>    pname = "jsonschema";
> -  version = "4.17.3";
> +  version = "4.18.3";

Maybe it'd be better to add a comment here explaining why not use 4.18.4 ? Or even better - a link to an upstream issue about the failing test?
