From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshcentral: 0.8.98 -> 0.9.50
Date: Tue, 02 Nov 2021 11:05:47 +0000
Message-ID: <143504.rc740950016@nixpkgs.nixlore.dev>
In-Reply-To: <143504.rc739630946@nixpkgs.nixlore.dev>
References: <143504@nixpkgs.nixlore.dev> <143504.rc739630946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143504#discussion_r740950016
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix
> @@ -1,60 +1,148 @@
> -{ fetchurl, fetchgit, linkFarm, runCommand, gnutar }: rec {
> +{ fetchurl, fetchgit, linkFarm, runCommandNoCC, gnutar }: rec {

Fixed, thanks!
