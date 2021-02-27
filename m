From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: 78.4.0 -> 78.8.0
Date: Sat, 27 Feb 2021 11:36:19 +0000
Message-ID: <114030.rc584110279@nixpkgs.nixlore.dev>
In-Reply-To: <114030.rc583909467@nixpkgs.nixlore.dev>
References: <114030@nixpkgs.nixlore.dev> <114030.rc583909467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114030#discussion_r584110279
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/78.nix b/pkgs/development/interpreters/spidermonkey/78.nix
> @@ -96,6 +95,16 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace js/public/StructuredClone.h \
> +         --replace "class SharedArrayRawBufferRefs {" \
> +                   "class JS_PUBLIC_API SharedArrayRawBufferRefs {"
> +  '';
> +
>    meta = with lib; {
>      description = "Mozilla's JavaScript engine written in C/C++";
>      homepage = "https://developer.mozilla.org/en/SpiderMonkey";

updated
