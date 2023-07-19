From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Wed, 19 Jul 2023 12:33:53 +0000
Message-ID: <244135.rc1268010227@nixpkgs.nixlore.dev>
In-Reply-To: <244135.rc1267847336@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev> <244135.rc1267847336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#discussion_r1268010227
X-GitHub-Login: SuperSandro2000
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

found the actual issue, I didn't properly bump referencing.

https://github.com/python-jsonschema/jsonschema/issues/1135
