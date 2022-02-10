From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php80: 8.0.14 -> 8.0.15
Date: Thu, 10 Feb 2022 12:53:01 +0000
Message-ID: <158560.rc803642089@nixpkgs.nixlore.dev>
In-Reply-To: <158560.patch.2b2bf3c12025@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev> <158560.patch.2b2bf3c12025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560#discussion_r803642089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -9,6 +9,7 @@ let
>      , nixosTests
>      , tests
>      , fetchurl
> +    , fetchpatch

That is unused now.
