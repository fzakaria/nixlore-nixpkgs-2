From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.rope: fix tests
Date: Mon, 22 Mar 2021 14:02:25 +0000
Message-ID: <117231.rc598742216@nixpkgs.nixlore.dev>
In-Reply-To: <117231.patch.f4068932bf0f@nixpkgs.nixlore.dev>
References: <117231@nixpkgs.nixlore.dev> <117231.patch.f4068932bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117231#discussion_r598742216
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -9,6 +9,15 @@ buildPythonPackage rec {
>      sha256 = "786b5c38c530d4846aa68a42604f61b4e69a493390e3ca11b88df0fbfdc3ed04";
>    };
>  
> +  patches = [
> +    # Python 3.9 ast changes
> +    (fetchpatch {
> +      url = "https://github.com/python-rope/rope/pull/333.patch";

I hope this is okay as the PR has already been merged.
