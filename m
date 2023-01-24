From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 22:08:12 +0000
Message-ID: <212328.rc1085993048@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085978856@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085978856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085993048
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -497,6 +499,8 @@ with pkgs;
>  
>    frugal = callPackage ../development/tools/frugal { };
>  
> +  gclient-wrapped = callPackage ../development/tools/gclient-wrapped {};

That kinda makes sense except `kubernetes-helm-wrapped` is one that has wrapped in its name.
