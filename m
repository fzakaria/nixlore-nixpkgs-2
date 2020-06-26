From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 05:01:14 +0000
Message-ID: <91464.rc445968219@nixpkgs.nixlore.dev>
In-Reply-To: <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev> <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#discussion_r445968219
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frameioclient/default.nix b/pkgs/development/python-modules/frameioclient/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +    meta = {
> +      description = "Python library for to interface with frame.io's restful api";
> +      homepage = "https://github.com/Frameio/python-frameio-client";
> +      license = lib.licenses.bsd3;
> +      platforms = lib.platforms.all;
> +      maintainers = with lib.maintainers; [ drfacepalm ];
> +    };

```suggestion
    meta = with lib; {
      description = "Python library for to interface with frame.io's restful api";
      homepage = "https://github.com/Frameio/python-frameio-client";
      license = licenses.bsd3;
      platforms = platforms.all;
      maintainers = with maintainers; [ drfacepalm ];
    };
```
