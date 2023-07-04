From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.3.2
Date: Tue, 04 Jul 2023 20:46:02 +0000
Message-ID: <240375.rc1252349223@nixpkgs.nixlore.dev>
In-Reply-To: <240375.rc1252337510@nixpkgs.nixlore.dev>
References: <240375@nixpkgs.nixlore.dev> <240375.rc1252337510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240375#discussion_r1252349223
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1799,6 +1799,8 @@ with pkgs;
>  
>    systeroid = callPackage ../tools/system/systeroid { };
>  
> +  tailwindcss-bin = callPackage ../development/tools/tailwindcss { };

When I search for `-bin` in nixpkgs I see many results with this suffix and the description "binary package". How are those different?
