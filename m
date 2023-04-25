From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mymcplus: init at 3.0.5
Date: Tue, 25 Apr 2023 19:05:29 +0000
Message-ID: <222015.rc1176925376@nixpkgs.nixlore.dev>
In-Reply-To: <222015.patch.2683d63d7f62@nixpkgs.nixlore.dev>
References: <222015@nixpkgs.nixlore.dev> <222015.patch.2683d63d7f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222015#discussion_r1176925376
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2220,6 +2220,8 @@ with pkgs;
>    mgba = callPackage ../applications/emulators/mgba {
>    };
>  
> +  mymcplus = callPackage ../tools/filesystems/mymcplus { };

Is this a good place? or should this be in `../applications/emulators/` instead?
