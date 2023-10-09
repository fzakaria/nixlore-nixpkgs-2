From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regols: init at 0.2.2
Date: Mon, 09 Oct 2023 19:21:57 +0000
Message-ID: <230297.rc1350719082@nixpkgs.nixlore.dev>
In-Reply-To: <230297.r1665136305@nixpkgs.nixlore.dev>
References: <230297@nixpkgs.nixlore.dev> <230297.r1665136305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230297#discussion_r1350719082
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17451,6 +17451,8 @@ with pkgs;
>  
>    nil = callPackage ../development/tools/language-servers/nil { };
>  
> +  regols = callPackage ../development/tools/language-servers/regols { };

There's a merge conflict in this file. Specifically for this case [RFC 140 was created](https://github.com/NixOS/rfcs/pull/140). You can switch to put files in `pkgs/by-name.` as explained in the RFC.
