From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 10 May 2021 03:50:18 +0000
Message-ID: <117591.rc629032936@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc628914725@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc628914725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r629032936
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9907,7 +9907,10 @@ in
>  
>    ### SHELLS
>  
> -  runtimeShell = "${runtimeShellPackage}${runtimeShellPackage.shellPath}";
> +  runtimeShell = if stdenv.targetPlatform.isAndroid

Sure.
