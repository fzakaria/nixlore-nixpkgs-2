From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-manta: 5.3.2 -> 5.4.1
Date: Wed, 20 Sep 2023 16:19:21 +0000
Message-ID: <256160.rc1331892311@nixpkgs.nixlore.dev>
In-Reply-To: <256160.rc1331676148@nixpkgs.nixlore.dev>
References: <256160@nixpkgs.nixlore.dev> <256160.rc1331676148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256160#discussion_r1331892311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -1,41 +1,35 @@
> [...]
>  buildNpmPackage rec {
> -  pname = "manta";
> -  inherit (source) version;
> -
> -  src = fetchurl {
> -    url = "https://registry.npmjs.org/${pname}/-/${source.filename}";
> -    hash = source.integrity;
> +  pname = "node-manta";

@teutat3s Can you try to change the pname just so we can see the ofborg failure?
