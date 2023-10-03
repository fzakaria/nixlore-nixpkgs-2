From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mml: init at 1.0.0
Date: Tue, 03 Oct 2023 09:27:12 +0000
Message-ID: <258758.rc1343798496@nixpkgs.nixlore.dev>
In-Reply-To: <258758.rc1343736708@nixpkgs.nixlore.dev>
References: <258758@nixpkgs.nixlore.dev> <258758.rc1343736708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258758#discussion_r1343798496
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32701,6 +32701,8 @@ with pkgs;
>  
>    meerk40t-camera = callPackage ../applications/misc/meerk40t/camera.nix { };
>  
> +  mml = callPackage ../tools/text/mml { };

Sorry if the question sounds stupid, but what is the difference between both? I mean, why one rather than the other location?
