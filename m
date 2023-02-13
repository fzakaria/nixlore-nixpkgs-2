From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: mark as unbroken on darwin
Date: Mon, 13 Feb 2023 21:44:32 +0000
Message-ID: <216219.rc1105048154@nixpkgs.nixlore.dev>
In-Reply-To: <216219.rc1105013860@nixpkgs.nixlore.dev>
References: <216219@nixpkgs.nixlore.dev> <216219.rc1105013860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216219#discussion_r1105048154
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -262,7 +262,7 @@ stdenv.mkDerivation rec {
>      description = "A cross-language development platform for in-memory data";
>      homepage = "https://arrow.apache.org/docs/cpp/";
>      license = licenses.asl20;
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin; # waiting on gtest changes in staging
> +    broken = stdenv.isLinux && stdenv.isAarch64; # waiting on gtest changes in staging

Yes, waiting on the next staging-next iteration (TBD).
