From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 16:49:35 +0000
Message-ID: <125350.rc644966723@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644550843@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644550843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644966723
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "typedb";
> +  version = typedbVersion;
> +
> +  src = srcFolder;
> +
> +  phases = [ "installPhase" "installCheckPhase" ];

a question regarding this:
if i `fetchurl` why is the tar.gz file automatically unpacked?
is this related to the unpackPhase?
