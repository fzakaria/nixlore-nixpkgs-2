From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 01 Nov 2022 07:19:53 +0000
Message-ID: <194345.rc1010155045@nixpkgs.nixlore.dev>
In-Reply-To: <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1010155045
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,13 @@
> +# pkgs.mkBinaryCache {#sec-pkgs-binary-cache}
> +
> +`pkgs.mkBinaryCache` is a function for creating Nix flat-file binary caches. Such a cache exists as a directory on disk, and can be used as a Nix substituter by passing `--substituter file:///path/to/cache` to Nix commands.

Please make a full usage example, starting with such a derivation and using it on a full command line. While what you've written is in principle enough for an experienced user to abstract over, it is by far not detailed enough for a beginner to make sense of. Where does the binary cache end up? A full example will show the store path on stdout. How exactly do you use it as substituter? A full example will present a complete command line.

Also please link to the Nix manual for the relevant commands and flags if you mention them in the prose part, this makes discovery much easier.
