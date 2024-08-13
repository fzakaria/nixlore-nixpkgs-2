From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Tue, 13 Aug 2024 12:44:43 +0000
Message-ID: <163583.rc1715231465@nixpkgs.nixlore.dev>
In-Reply-To: <163583.patch.ace45b44b8a4@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.patch.ace45b44b8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1715231465
X-GitHub-Login: philiptaron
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

This change is unrelated, please revert.
