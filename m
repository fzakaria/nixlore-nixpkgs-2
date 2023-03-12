From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gladtex: init at unstable-2023-01-22
Date: Sun, 12 Mar 2023 19:33:19 +0000
Message-ID: <220276.rc1133311132@nixpkgs.nixlore.dev>
In-Reply-To: <220276.rc1133150591@nixpkgs.nixlore.dev>
References: <220276@nixpkgs.nixlore.dev> <220276.rc1133150591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220276#discussion_r1133311132
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/gladtex/default.nix b/pkgs/tools/typesetting/tex/gladtex/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, fetchFromGitHub
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "gladtex";
> +  version = "unstable-2022-03-09";

(PS: I don't have the power to merge this unfortunately)
