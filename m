From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: make it a package rather than an application
Date: Wed, 15 Jun 2022 18:38:12 +0000
Message-ID: <177782.rc898298127@nixpkgs.nixlore.dev>
In-Reply-To: <177782.patch.89fdc6396517@nixpkgs.nixlore.dev>
References: <177782@nixpkgs.nixlore.dev> <177782.patch.89fdc6396517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177782#discussion_r898298127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgcli/default.nix b/pkgs/development/tools/database/pgcli/default.nix
> @@ -18,7 +18,7 @@
>  , mock
>  }:
>  
> -buildPythonApplication rec {
> +buildPythonPackage rec {

Can you add a comment why `buildPythonPackage` is used here, so that no one is changing it back?
