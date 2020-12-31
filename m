From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Thu, 31 Dec 2020 19:22:22 +0000
Message-ID: <107214.rc550667663@nixpkgs.nixlore.dev>
In-Reply-To: <107214.rc546346623@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.rc546346623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r550667663
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -1,58 +1,185 @@
> [...]
> +      # Build whatever possible as a module, if not stated in the extra config.
> +      autoModules = true;
> +      target = "bzImage";
> +    };
>    };
>  
> -  pc64 = pcBase // { kernelArch = "x86_64"; };
> +  pc64 = pcBase // {

Oh i just forgot about it!
