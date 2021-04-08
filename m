From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Thu, 08 Apr 2021 19:09:20 +0000
Message-ID: <118831.rc610016487@nixpkgs.nixlore.dev>
In-Reply-To: <118831.rc609998241@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.rc609998241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610016487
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

As a result of running the script, I guess it's the same hash but in the new format. I'll change it back!
