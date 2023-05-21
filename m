From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 21 May 2023 08:50:52 +0000
Message-ID: <215158.rc1199724366@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.a36d1107a89d@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.a36d1107a89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1199724366
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16352,7 +16352,10 @@ with pkgs;
>  
>    ograc = callPackage ../development/tools/rust/ograc { };
>  
> +  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };

This set should also be flattened to expose all the VMs that are built as top-level packages.
