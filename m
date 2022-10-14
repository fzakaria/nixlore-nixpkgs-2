From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-publish: init at 1.8.1
Date: Fri, 14 Oct 2022 14:32:55 +0000
Message-ID: <190309.rc995829846@nixpkgs.nixlore.dev>
In-Reply-To: <190309.rc995681437@nixpkgs.nixlore.dev>
References: <190309@nixpkgs.nixlore.dev> <190309.rc995681437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190309#discussion_r995829846
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-publish/default.nix b/pkgs/applications/version-management/git-and-tools/git-publish/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, python, perl, fetchFromGitHub }:
> +stdenv.mkDerivation rec {

Do we have a written convention for this now? If not I won't apply this.
