From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: allow enabling framework on darwin
Date: Thu, 02 Mar 2023 13:46:23 +0000
Message-ID: <208636.rc1123123282@nixpkgs.nixlore.dev>
In-Reply-To: <208636.patch.a440e955e049@nixpkgs.nixlore.dev>
References: <208636@nixpkgs.nixlore.dev> <208636.patch.a440e955e049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208636#discussion_r1123123282
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -41,6 +42,7 @@
>  , stripBytecode ? true
>  , includeSiteCustomize ? true
>  , static ? stdenv.hostPlatform.isStatic
> +, enableFramework ? false

Name shouldn't be `frameworks` because it is a name and not a plural?

(Considering source is from: `darwin.apple_sdk.frameworks`)
