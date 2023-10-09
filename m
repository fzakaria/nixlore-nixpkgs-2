From: "alias-dev" <alias-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regols: init at 0.2.2
Date: Mon, 09 Oct 2023 21:43:41 +0000
Message-ID: <230297.rc1350809128@nixpkgs.nixlore.dev>
In-Reply-To: <230297.rc1350719082@nixpkgs.nixlore.dev>
References: <230297@nixpkgs.nixlore.dev> <230297.rc1350719082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230297#discussion_r1350809128
X-GitHub-Login: alias-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17451,6 +17451,8 @@ with pkgs;
>  
>    nil = callPackage ../development/tools/language-servers/nil { };
>  
> +  regols = callPackage ../development/tools/language-servers/regols { };

Thanks @doronbehar, I've made the requested changes, and have rebuilt and tested the binary. Is this now looking OK?
