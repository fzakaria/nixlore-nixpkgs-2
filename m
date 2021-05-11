From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 11 May 2021 20:10:25 +0000
Message-ID: <116365.rc630507570@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623369948@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623369948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r630507570
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -1,57 +1,96 @@
> [...]
> +    # export-ignore" and "/doc/ export-ignore" so some directories are
> +    # not included in the tarball downloaded by fetchzip. setting
> +    # fetchSubmodules works around this by using fetchgit instead of
> +    # fetchzip.
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [

Makes sense! I will file a bug upstream, then I can debug later (perhaps asking for temporary access to the community build box). Thanks for the suggestion :)
