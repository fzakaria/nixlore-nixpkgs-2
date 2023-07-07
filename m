From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: add update script
Date: Fri, 07 Jul 2023 00:13:41 +0000
Message-ID: <241960.rc1255052146@nixpkgs.nixlore.dev>
In-Reply-To: <241960.rc1255009166@nixpkgs.nixlore.dev>
References: <241960@nixpkgs.nixlore.dev> <241960.rc1255009166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241960#discussion_r1255052146
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -13,6 +14,8 @@
>  }:
>  
>  let
> +  repoUrl = "https://github.com/liquibase/liquibase";

This is required because it uses `fetchurl` to get the release artifacts instead of `fetchFromGitHub`.
