From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Tue, 04 Aug 2020 08:16:27 +0000
Message-ID: <94442.rc464879665@nixpkgs.nixlore.dev>
In-Reply-To: <94442.rc463991629@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.rc463991629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r464879665
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -153,6 +153,8 @@ in
>  
>    buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
>  
> +  buildFHSUserEnvBw = callPackage ../build-support/build-fhs-userenv-bw { };

Ok. I would still prefer a version number in this case to clearly communicate that.
