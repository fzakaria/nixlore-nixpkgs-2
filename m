From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Wed, 23 Sep 2020 11:41:28 +0000
Message-ID: <98541.rc493487190@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.fd33052999bd@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.fd33052999bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r493487190
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/print-reexports/default.nix b/pkgs/os-specific/darwin/apple-sdk/print-reexports/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, libyaml }:
> +
> +stdenv.mkDerivation {
> +  name = "print-reexports";
> +  src = stdenv.lib.sourceFilesBySuffices ./. [".c"];

Fine for now, but perhaps it would be best to move this to eg. the stubs repo in the future.
