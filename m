From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Wed, 14 Aug 2024 05:53:10 +0000
Message-ID: <163583.rc1716344947@nixpkgs.nixlore.dev>
In-Reply-To: <163583.rc1715231465@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.rc1715231465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1716344947
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35854,7 +35856,11 @@ with pkgs;
> [...]
>    frozen-bubble = callPackage ../games/frozen-bubble { };
>  
> -  fsg = callPackage ../games/fsg { };
> +  fsg = callPackage ../games/fsg {
> +    wxGTK = wxGTK28.override {
> +      unicode = false;
> +    };
> +  };

Thanks. Haven’t noticed it (until recently). Was probably included by error.
