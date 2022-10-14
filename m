From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-publish: init at 1.8.1
Date: Fri, 14 Oct 2022 17:32:43 +0000
Message-ID: <190309.rc995984714@nixpkgs.nixlore.dev>
In-Reply-To: <190309.rc995681437@nixpkgs.nixlore.dev>
References: <190309@nixpkgs.nixlore.dev> <190309.rc995681437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190309#discussion_r995984714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-publish/default.nix b/pkgs/applications/version-management/git-and-tools/git-publish/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, python, perl, fetchFromGitHub }:
> +stdenv.mkDerivation rec {

@lheckemann we do not have written rules for literally everything and I don't want to write rules for everything. It would make it a lot easier if you could just incorporate style changes together with the other 3 changes. If it would be the only comment then I would have completely ignored it. Thank you.
