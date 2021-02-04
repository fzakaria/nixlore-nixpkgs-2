From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Thu, 04 Feb 2021 11:16:48 +0000
Message-ID: <111632.rc570143159@nixpkgs.nixlore.dev>
In-Reply-To: <111632.rc569426395@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.rc569426395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r570143159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "iotools";
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "adurbin";
> +    repo = pname;
> +    rev = "18949fdc4dedb1da3f51ee83a582b112fb9f2c71";

Then the version should be changed to unstable-XXXX-XX-XX where XXXX-XX-XX is the date of the commit.
