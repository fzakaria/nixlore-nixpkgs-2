From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gladtex: init at unstable-2023-01-22
Date: Sun, 12 Mar 2023 09:19:45 +0000
Message-ID: <220276.rc1133216752@nixpkgs.nixlore.dev>
In-Reply-To: <220276.rc1133150591@nixpkgs.nixlore.dev>
References: <220276@nixpkgs.nixlore.dev> <220276.rc1133150591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220276#discussion_r1133216752
X-GitHub-Login: cyclic-pentane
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

Sorry, should've documented that. The reason for why I chose master is that gladtex (surprisingly) did not work on the tags I tested. You're right though that it should be `unstable-2023-01-22` instead of `unstable-2022-03-09`, I guess I was a bit too tired when I wrote this derivation :sweat_smile:
