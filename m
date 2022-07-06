From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Wed, 06 Jul 2022 04:15:29 +0000
Message-ID: <180299.rc914398117@nixpkgs.nixlore.dev>
In-Reply-To: <180299.rc914382935@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.rc914382935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r914398117
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.1.1";
> +in
> +stdenv.mkDerivation {
> +  pname = "bun";
> +  version = version;
> +  src = fetchurl {
> +    url = "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-linux-x64.zip";
> +    sha256 = "sha256-UcBNcWJ7+ZhoUn9qADl6uovAE6kOHvGgIICk6T0pHA0=";

I'll go with the tarballs for now. I've hacked on zig with nixos a bunch a while back and the story for it isn't great yet. I have no Darwin machines so I'll just have it grab the right tarball and trust that it will work.
