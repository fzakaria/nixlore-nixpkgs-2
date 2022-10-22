From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osh-tool: init at 0.2.0
Date: Sat, 22 Oct 2022 03:44:57 +0000
Message-ID: <197076.rc1002322094@nixpkgs.nixlore.dev>
In-Reply-To: <197076.patch.d191dc4ff743@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev> <197076.patch.d191dc4ff743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076#discussion_r1002322094
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/osh-tool/default.nix b/pkgs/development/tools/osh-tool/default.nix
> @@ -29,6 +29,5 @@ nimPackages.buildNimPackage rec {
>      license = lib.licenses.agpl3;
>      platforms = nim.meta.platforms;
>      maintainers = with maintainers; [ sourceindex ];
> -

You can squash such minor typo corrections, as if they never existed.
