From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Tue, 04 Aug 2020 15:17:55 +0000
Message-ID: <94442.rc465129405@nixpkgs.nixlore.dev>
In-Reply-To: <94442.rc463991629@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.rc463991629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r465129405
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

I've made it clearer what is what now.

I also changed chrootenv -> fhsenv where applicable.
