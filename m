From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sat, 13 Mar 2021 12:27:10 +0000
Message-ID: <116067.rc593745121@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc593438989@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc593438989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r593745121
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,49 @@
> +{ fetchgit, lib, stdenv, which }:
> +
> +let
> +  baseName = "empty";
> +  rev = "6e81f477dba6c2f9086da70b02abec71b64fb16e";
> +  baseVersion = "0.6.21b";
> +  version = baseVersion + "+1-git-" + (builtins.substring 0 7 rev);

It's a commit after a release: the release is 0.6.21b, the +1 is one commit after the release, the git-rev substring is the commit hash of that commit. Should I label it in a different way?
