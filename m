From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: unstable-2023-07-10 -> unstable-2023-07-21
Date: Sun, 23 Jul 2023 20:57:25 +0000
Message-ID: <244693.rc1271557057@nixpkgs.nixlore.dev>
In-Reply-To: <244693.rc1271486254@nixpkgs.nixlore.dev>
References: <244693@nixpkgs.nixlore.dev> <244693.rc1271486254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244693#discussion_r1271557057
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -60,5 +61,8 @@ nimPackages.buildNimPackage rec {
>      mainProgram = "nitter";
>    };
>  
> -  passthru.tests = { inherit (nixosTests) nitter; };
> +  passthru = {
> +    tests = { inherit (nixosTests) nitter; };
> +    updateScript = unstableGitUpdater {};
> +  };

Updated.
