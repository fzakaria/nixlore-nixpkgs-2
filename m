From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactphysics3d: init at 0.9.0
Date: Wed, 18 Oct 2023 23:53:31 +0000
Message-ID: <258555.rc1364701285@nixpkgs.nixlore.dev>
In-Reply-To: <258555@nixpkgs.nixlore.dev>
References: <258555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258555#discussion_r1364701285
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12578,6 +12578,8 @@ with pkgs;
>  
>    react-native-debugger = callPackage ../development/tools/react-native-debugger { };
>  
> +  reactphysics3d = callPackage ../development/libraries/reactphysics3d { };

Please move the package to `pkgs/by-name/re/reactphysics3d/package.nix` and remove this line, thanks.
