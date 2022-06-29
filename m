From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Wed, 29 Jun 2022 02:05:19 +0000
Message-ID: <179500.rc909134404@nixpkgs.nixlore.dev>
In-Reply-To: <179500.patch.08af75839643@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.patch.08af75839643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r909134404
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +let
> +  revision = "e0d6d2f59344f853a4a204d5313db6b6a5e5de7d";
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "gf";
> +  version = "2+${builtins.substring 0 7 revision}";

This is not Archlinux.

Put something like `version = unstable-YYYY-MM-DD;`
