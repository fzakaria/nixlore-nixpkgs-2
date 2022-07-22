From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 22 Jul 2022 14:21:53 +0000
Message-ID: <181963.rc927702865@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc927593793@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc927593793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r927702865
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12378,6 +12378,8 @@ with pkgs;
>  
>    yarn-bash-completion = callPackage ../shells/bash/yarn-completion { };
>  
> +  ble-sh = callPackage ../shells/bash/ble.sh { };

Is this the standard way of naming in Nix packages that we should follow?
