From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 14:22:53 +0000
Message-ID: <133753.rc695804811@nixpkgs.nixlore.dev>
In-Reply-To: <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r695804811
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1432,6 +1502,38 @@ let
> [...]
> +    meta = {
> +      homepage = "https://github.com/mongodb-labs/mongo-perl-bson";
> +      description = "BSON serialization and deserialization (EOL)";
> +      license = lib.licenses.asl20;
> +    };
> +  };
> +
> +  BSONXS = buildPerlPackage {

Ditto
