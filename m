From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Sat, 23 Jul 2022 04:06:11 +0000
Message-ID: <182418.rc928074390@nixpkgs.nixlore.dev>
In-Reply-To: <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r928074390
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchFromGitHub, gnat, gprbuild }:
> +
> +stdenv.mkDerivation {
> +  pname = "alire";
> +  version = "1.3-dev";

```suggestion
  version = "1.3-dev-2022-06-24";
```
Since version 1.3-dev is not released version, the commit date should be included.
> If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format.
https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
