From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: #135934 follow-up corrections
Date: Sat, 11 Sep 2021 11:47:57 +0000
Message-ID: <137277.rc706603293@nixpkgs.nixlore.dev>
In-Reply-To: <137277.rc706256300@nixpkgs.nixlore.dev>
References: <137277@nixpkgs.nixlore.dev> <137277.rc706256300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137277#discussion_r706603293
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -273,7 +273,7 @@ let
>          wrapProgram "$out/bin/prisma" \
>            --prefix PRISMA_MIGRATION_ENGINE_BINARY : "${prisma-engines}/bin/migration-engine" \
>            --prefix PRISMA_QUERY_ENGINE_BINARY : "${prisma-engines}/bin/query-engine" \
> -          --prefix PRISMA_QUERY_ENGINE_LIBRARY : "${lib.getLib prisma-engines}/libquery_engine.so.node"
> +          --prefix PRISMA_QUERY_ENGINE_LIBRARY : "${lib.getLib prisma-engines}/libquery_engine.so.node" \

@Pamplemousse If the path is also different for you just the path change would be enough in my opinion.
