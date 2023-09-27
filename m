From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexmark-aex: init at 1.0
Date: Wed, 27 Sep 2023 08:52:07 +0000
Message-ID: <257224.rc1338283481@nixpkgs.nixlore.dev>
In-Reply-To: <257224.patch.145f7181aad5@nixpkgs.nixlore.dev>
References: <257224@nixpkgs.nixlore.dev> <257224.patch.145f7181aad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257224#discussion_r1338283481
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexmark-aex/package.nix b/pkgs/by-name/le/lexmark-aex/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +, autoPatchelfHook
> +, perl
> +, avahi
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "lexmark-aex";
> +  version = "1.0";

where did you get the version numbr from?
