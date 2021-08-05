From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyunbound: 1.9.3 -> 1.13.1 and fix build
Date: Thu, 05 Aug 2021 21:52:29 +0000
Message-ID: <132811.c893831967@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811#issuecomment-893831967
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * warning: [stale-substitute](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md)
>       Stale substituteInPlace detected.
>       substituteStream(): WARNING: pattern 'libdir='/build/unbound-1.13.1/lib/python3.9/site-packages'' doesn't match anything in file '_unbound.la'
>       Near pkgs/tools/networking/unbound/python.nix:58:0:
>       ```
>          |
>       58 |     description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
>          | ^
>       ```
> 
>     * warning: [stale-substitute](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md)
>       Stale substituteInPlace detected.
>       substituteStream(): WARNING: pattern 'libdir='/build/unbound-1.13.1/lib/python3.8/site-packages'' doesn't match anything in file '_unbound.la'
>       Near pkgs/tools/networking/unbound/python.nix:58:0:
>       ```
>          |
>       58 |     description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
>          | ^
>       ```

I am yet to check but I think this but it may be a false positive as  `_unbound.la` is a binary file.
