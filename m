From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgit-fish: init 0.0.0
Date: Mon, 26 Apr 2021 07:36:24 +0000
Message-ID: <120673.rc620043004@nixpkgs.nixlore.dev>
In-Reply-To: <120673.patch.16e9a584c4ba@nixpkgs.nixlore.dev>
References: <120673@nixpkgs.nixlore.dev> <120673.patch.16e9a584c4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120673#discussion_r620043004
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildFishPlugin, fetchFromGitHub }:
> +
> +buildFishPlugin rec {
> +  pname = "forgit";
> +  version = "0.0.0";

Version should be the `unstable-<date of the commit>` in YYYY-MM-DD format
