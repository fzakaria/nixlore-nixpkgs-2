From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 12:15:44 +0000
Message-ID: <256884.rc1340041376@nixpkgs.nixlore.dev>
In-Reply-To: <256884.rc1340005228@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.rc1340005228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1340041376
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9593,6 +9593,8 @@ with pkgs;
>  
>    just = callPackage ../development/tools/just { };
>  
> +  justbuild = callPackage ../development/tools/build-managers/justbuild { };

Done, thanks
