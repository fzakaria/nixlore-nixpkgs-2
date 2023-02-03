From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Fri, 03 Feb 2023 13:00:49 +0000
Message-ID: <214238.rc1095774516@nixpkgs.nixlore.dev>
In-Reply-To: <214238.rc1095364841@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.rc1095364841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1095774516
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39006,4 +39006,6 @@ with pkgs;
>    resgate = callPackage ../servers/resgate { };
>  
>    oversteer = callPackage ../applications/misc/oversteer { };
> +
> +  s0ix-selftest-tool = callPackage ../tools/system/s0ix-selftest-tool { };

There is little order in this file, and there are probably two dozen places that would be "roughly alphabetical". I moved it up to a different area anyway.
