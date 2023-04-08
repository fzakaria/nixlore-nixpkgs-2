From: "chaoky" <chaoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Sat, 08 Apr 2023 01:25:47 +0000
Message-ID: <214085.rc1161041793@nixpkgs.nixlore.dev>
In-Reply-To: <214085.rc1160964454@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev> <214085.rc1160964454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#discussion_r1161041793
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39922,4 +39922,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  activityWatch = callPackage ../applications/misc/activitywatch { };

sorted!
