From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Thu, 08 Apr 2021 19:18:46 +0000
Message-ID: <118831.rc610023754@nixpkgs.nixlore.dev>
In-Reply-To: <118831.rc609998241@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.rc609998241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610023754
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R23.nix b/pkgs/development/interpreters/erlang/R23.nix
> @@ -4,5 +4,5 @@
>  # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
>  mkDerivation {
>    version = "23.3.1";
> -  sha256 = "1nx9yv3l8hf37js7pqs536ywy786mxhkqba1jsmy1b3yc6xki1mq";
> +  sha256 = "sha256-uIY4u2F+rOCrlkEtPGGvBh3PvRlF43u0PMNBRMf2qds=";

The script shouldn't change the hash if the version hasn't increased, actually, what happen is that I replaced this file with an older version to check that it was able to update it, and it ended up with the new hash format.
