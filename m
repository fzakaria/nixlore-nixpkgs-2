From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexmark-aex: init at 1.0
Date: Sat, 30 Sep 2023 12:43:50 +0000
Message-ID: <257224.rc1341955394@nixpkgs.nixlore.dev>
In-Reply-To: <257224.rc1338283481@nixpkgs.nixlore.dev>
References: <257224@nixpkgs.nixlore.dev> <257224.rc1338283481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257224#discussion_r1341955394
X-GitHub-Login: tobim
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

It's in the filename.
