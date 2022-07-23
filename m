From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hedgedoc/update installation procedure
Date: Sat, 23 Jul 2022 23:07:31 +0000
Message-ID: <182607.rc928173777@nixpkgs.nixlore.dev>
In-Reply-To: <182607.patch.ba2fe3dc3412@nixpkgs.nixlore.dev>
References: <182607@nixpkgs.nixlore.dev> <182607.patch.ba2fe3dc3412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182607#discussion_r928173777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -73,15 +73,15 @@ mkYarnPackage rec {
>  
>      pushd node_modules/sqlite3
>      export CPPFLAGS="-I${nodejs}/include/node"
> -    npm run install --build-from-source --nodedir=${nodejs}/include/node
> +    yarn install --frozen-lockfile

that is just for sqlite3 which shouldn't matter to much.
