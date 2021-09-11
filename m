From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python39Packages.python-openstackclient: init at 5.6.0
Date: Sat, 11 Sep 2021 12:31:53 +0000
Message-ID: <137368.rc706607714@nixpkgs.nixlore.dev>
In-Reply-To: <137368@nixpkgs.nixlore.dev>
References: <137368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137368#discussion_r706607714
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zk-shell/default.nix b/pkgs/applications/misc/zk-shell/default.nix
> @@ -1,8 +1,8 @@
> -{ lib, fetchFromGitHub, pythonPackages }:
> +{ lib, fetchFromGitHub, python3Packages }:
>  
> -pythonPackages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
> +  pname = "zk-shell";

This `zk-shell` package seems to be added here by mistake.
Comes from PR #137350 from SuperSandro2000/zk-shell
