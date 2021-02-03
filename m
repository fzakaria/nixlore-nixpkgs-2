From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Wed, 03 Feb 2021 16:53:49 +0000
Message-ID: <111632.rc569577018@nixpkgs.nixlore.dev>
In-Reply-To: <111632.rc569426395@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.rc569426395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r569577018
X-GitHub-Login: felixsinger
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

If it doesn't hurt too much, I would like to use the git revision since iotools got many improvements since v1.6.
