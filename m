From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hastygram: new python3 package and NixOS module
Date: Fri, 22 Jan 2021 18:53:41 +0000
Message-ID: <110523.rc562840470@nixpkgs.nixlore.dev>
In-Reply-To: <110523.rc562835416@nixpkgs.nixlore.dev>
References: <110523@nixpkgs.nixlore.dev> <110523.rc562835416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110523#discussion_r562840470
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hastygram/default.nix b/pkgs/development/python-modules/hastygram/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      cd deps/hastygram
> +      make

Nice tip, thanks.
