From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Sun, 25 Jul 2021 22:23:39 +0000
Message-ID: <131493.rc676210291@nixpkgs.nixlore.dev>
In-Reply-To: <131493.patch.045d6f35d92e@nixpkgs.nixlore.dev>
References: <131493@nixpkgs.nixlore.dev> <131493.patch.045d6f35d92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493#discussion_r676210291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/polymake/default.nix b/pkgs/applications/science/math/polymake/default.nix
> @@ -1,27 +1,34 @@
> [...]
> +  version = "4.4";
>  
>    src = fetchurl {
> -    url = "https://polymake.org/lib/exe/fetch.php/download/polymake-3.2r4.tar.bz2";
> -    sha256 = "02jpkvy1cc6kc23vkn7nkndzr40fq1gkb3v257bwyi1h5d37fyqy";
> +    # "The minimal version is a packager friendly version which omits
> +    # the bundled sources of cdd, lrs, libnormaliz, nauty and
> +    # jReality."

```suggestion
    # the bundled sources of cdd, lrs, libnormaliz, nauty and jReality."
```
