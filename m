From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: add update script
Date: Fri, 07 Jul 2023 00:22:44 +0000
Message-ID: <241960.rc1255057308@nixpkgs.nixlore.dev>
In-Reply-To: <241960.rc1255009166@nixpkgs.nixlore.dev>
References: <241960@nixpkgs.nixlore.dev> <241960.rc1255009166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241960#discussion_r1255057308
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

Also see here https://github.com/NixOS/nixpkgs/blob/af9aa4b566d719f8468746fde797dbde13c975df/pkgs/common-updater/git-updater.nix#L13
