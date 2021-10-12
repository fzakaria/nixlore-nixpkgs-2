From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Tue, 12 Oct 2021 16:12:38 +0000
Message-ID: <141221.rc727294477@nixpkgs.nixlore.dev>
In-Reply-To: <141221.r777590620@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.r777590620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r727294477
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -30,17 +30,6 @@ in rec {
>        non-null = builtins.filter (x: x != null) parts;
>      in builtins.concatStringsSep "-" non-null;
>  
> -  # https://docs.npmjs.com/files/package.json#license
> -  # TODO: support expression syntax (OR, AND, etc)

The `TODO` is still relevant
