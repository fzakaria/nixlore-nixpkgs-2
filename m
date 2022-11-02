From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice: init at 2.003
Date: Wed, 02 Nov 2022 16:14:30 +0000
Message-ID: <198964.rc1012006739@nixpkgs.nixlore.dev>
In-Reply-To: <198964.patch.b4a893c23d4b@nixpkgs.nixlore.dev>
References: <198964@nixpkgs.nixlore.dev> <198964.patch.b4a893c23d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198964#discussion_r1012006739
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/alice/default.nix b/pkgs/data/fonts/alice/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation (attrs: {
> +  pname = "Alice";
> +  version = "2.003";
> +
> +  outputs = [ "out" "woff2" ];

Is there any reason to this multiple output here?
