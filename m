From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.3.1 -> 1.4.0
Date: Tue, 16 Nov 2021 12:49:18 +0000
Message-ID: <141845.rc750239195@nixpkgs.nixlore.dev>
In-Reply-To: <141845.patch.92daf01de69c@nixpkgs.nixlore.dev>
References: <141845@nixpkgs.nixlore.dev> <141845.patch.92daf01de69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141845#discussion_r750239195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -23,17 +24,20 @@
> [...]
> +    sha256 = "sha256-Blwj4cqrrYXohnGyJYe+1NYifxqfS4DoVUHmxFf62i4=";
>    };
>  
>    # XXX: See patch files for relevant explanations.
> -  patches = [ ./patches/fix-makefile-sed.patch ./patches/tlp-sleep-service.patch ];
> +  patches = [
> +    ./patches/0001-makefile-correctly-sed-paths.patch
> +    ./patches/0002-tlp-sleep.service-reintroduce.patch

Normally we don't really nest patches in extra directories.
