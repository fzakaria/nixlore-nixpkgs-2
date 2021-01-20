From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix tests
Date: Wed, 20 Jan 2021 11:00:59 +0000
Message-ID: <110129.rc560872726@nixpkgs.nixlore.dev>
In-Reply-To: <110129.rc560865675@nixpkgs.nixlore.dev>
References: <110129@nixpkgs.nixlore.dev> <110129.rc560865675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110129#discussion_r560872726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
> @@ -17,6 +17,10 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> +    (fetchpatch {
> +      url = "${meta.homepage}/commit/6c210d828e8a57b12c716339ad1bf15c31cd4a55.patch";

Why?
