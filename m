From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-delta: init at 0.98.3
Date: Fri, 20 Nov 2020 00:10:48 +0000
Message-ID: <104276.rc527287006@nixpkgs.nixlore.dev>
In-Reply-To: <104276.patch.07d2079c1a30@nixpkgs.nixlore.dev>
References: <104276@nixpkgs.nixlore.dev> <104276.patch.07d2079c1a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104276#discussion_r527287006
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22028,6 +22028,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
>  
>    kvirc = libsForQt514.callPackage ../applications/networking/irc/kvirc { };
>  
> +  lambda-delta = callPackage ../development/misc/emulators/lambda-delta { };

Path is incorrect.
