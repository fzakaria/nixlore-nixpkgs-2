From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Sat, 08 Jul 2023 09:22:46 +0000
Message-ID: <241870.rc1257189536@nixpkgs.nixlore.dev>
In-Reply-To: <241870.rc1254947338@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev> <241870.rc1254947338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#discussion_r1257189536
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -14,31 +14,15 @@
> [...]
>    };
>  
>    outputs = [ "out" "man" "doc" "info" "perl" ];
>  
> -  # Parallel build is failing for missing depends. Known upstream as:
> -  #   https://savannah.gnu.org/bugs/?62084
> -  #   fixed, planned release: 1.23.0
> -  enableParallelBuilding = false;

I assumed that the explicit `enableParallelBuilding = false;` meant that parallel building is enabled by default; this PR is now updated accordingly, thanks @trofi.
