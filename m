From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 08:20:24 +0000
Message-ID: <142825.rc739029710@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739029710
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dhall/buildDhallUrl/default.nix b/pkgs/test/dhall/buildDhallUrl/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +# This file tests that dhallPackages.buildDhallUrl is able to successfully
> +# build a Nix Dhall package for a given remote Dhall import.
> +#
> +# TODO: It would be nice to extend this test to make sure that the resulting
> +# Nix Dhall package is has the expected contents.
> +
> +dhallPackages.buildDhallUrl {
> +  url = "https://raw.githubusercontent.com/cdepillabout/example-dhall-nix/e6a675c72ecd4dd23d254a02aea8181fe875747f/mydhallfile.dhall";

I don't know if it is necessary for this PR, but at some point it would be nice to change this to some more canonical Dhall example.

If we do change this to a difference example, it would be nice if the new example is relatively simple, so that the output from the example could be easily compared to an expected output.
