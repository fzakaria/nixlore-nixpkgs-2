From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: add update script
Date: Fri, 07 Jul 2023 16:56:59 +0000
Message-ID: <241960.rc1256135349@nixpkgs.nixlore.dev>
In-Reply-To: <241960.rc1255009166@nixpkgs.nixlore.dev>
References: <241960@nixpkgs.nixlore.dev> <241960.rc1255009166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241960#discussion_r1256135349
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

I was also using it in `src` to keep the repos in sync, but I won't push too hard on this. Pushed your suggestion.  See https://github.com/NixOS/nixpkgs/compare/2fa4712de1dfb5aa6426ea687a4fb557589a018c..625e2b7fec653ed0c8899f408c50ea4b6b25994d
