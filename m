From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.apptools: Enable more tests
Date: Fri, 29 Jul 2022 07:17:45 +0000
Message-ID: <182946.rc932939634@nixpkgs.nixlore.dev>
In-Reply-To: <182946.rc932628575@nixpkgs.nixlore.dev>
References: <182946@nixpkgs.nixlore.dev> <182946.rc932628575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182946#discussion_r932939634
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
> @@ -26,11 +26,20 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> +    # python310: Fix tests
> +    # https://github.com/enthought/apptools/issues/303
> +    (fetchpatch {
> +      url = "https://github.com/enthought/apptools/commit/0d65869701b3bab49d253c5489002664316b32fb.patch";

I updated the fetchpatch commit to the one being merged upstream :)
