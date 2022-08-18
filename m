From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-cpufreq: 1.7.1 -> 1.9.6
Date: Thu, 18 Aug 2022 09:24:57 +0000
Message-ID: <187047.rc948880791@nixpkgs.nixlore.dev>
In-Reply-To: <187047.patch.de3ec7b577e5@nixpkgs.nixlore.dev>
References: <187047@nixpkgs.nixlore.dev> <187047.patch.de3ec7b577e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187047#discussion_r948880791
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -2,16 +2,21 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1r27ydv258c6pc82za0wq8q8fj0j3r50c8wxc6r7dwr6wx8q3asx";
> +    sha256 = "sha256-+8M7PJiJvfFAKYgN93R4NML9GQR989DRnJnv+j0sjUI=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ click distro psutil ];
> +  propagatedBuildInputs = with python3Packages; [

This is just a minor thing but it would be good if you can sort the dependencies alphabetically
