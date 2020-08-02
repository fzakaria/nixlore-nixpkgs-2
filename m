From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Sun, 02 Aug 2020 10:28:51 +0000
Message-ID: <94442.rc464060360@nixpkgs.nixlore.dev>
In-Reply-To: <94442.rc463991629@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.rc463991629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r464060360
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -153,6 +153,8 @@ in
>  
>    buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
>  
> +  buildFHSUserEnvBw = callPackage ../build-support/build-fhs-userenv-bw { };

As I said in the other PR, the name is supposed to be temporary. Once everything is ported, we would drop the suffix entirely.
