From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix tests
Date: Wed, 20 Jan 2021 10:49:55 +0000
Message-ID: <110129.rc560865675@nixpkgs.nixlore.dev>
In-Reply-To: <110129.patch.82fc1ec36e9c@nixpkgs.nixlore.dev>
References: <110129@nixpkgs.nixlore.dev> <110129.patch.82fc1ec36e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110129#discussion_r560865675
X-GitHub-Login: SuperSandro2000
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

Please use the full url of the patch.
