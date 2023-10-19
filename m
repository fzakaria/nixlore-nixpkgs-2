From: "rexxDigital" <rexxDigital@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactphysics3d: init at 0.9.0
Date: Thu, 19 Oct 2023 05:18:04 +0000
Message-ID: <258555.rc1364903933@nixpkgs.nixlore.dev>
In-Reply-To: <258555.rc1364701285@nixpkgs.nixlore.dev>
References: <258555@nixpkgs.nixlore.dev> <258555.rc1364701285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258555#discussion_r1364903933
X-GitHub-Login: rexxDigital
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12578,6 +12578,8 @@ with pkgs;
>  
>    react-native-debugger = callPackage ../development/tools/react-native-debugger { };
>  
> +  reactphysics3d = callPackage ../development/libraries/reactphysics3d { };

> new top-level packages that use `pkgs.callPackage` should be in `by-name`

I see, so i should move it and remove it from top-level packages?
