From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refurb: init at 1.7.0
Date: Thu, 29 Sep 2022 07:41:01 +0000
Message-ID: <193309.rc983173926@nixpkgs.nixlore.dev>
In-Reply-To: <193309.rc982906803@nixpkgs.nixlore.dev>
References: <193309@nixpkgs.nixlore.dev> <193309.rc982906803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193309#discussion_r983173926
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15793,6 +15793,8 @@ with pkgs;
>      llvmPackages = llvmPackages_latest;
>    };
>  
> +  refurb = callPackage ../development/tools/refurb { python3 = python310; };

Thanks, I took all your suggestions in account. For some reason, I couldn't commit suggestions, so I copied the changes manually :(
