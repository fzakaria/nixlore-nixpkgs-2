From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde/plasma: 5.25.0 -> 5.25.1
Date: Sat, 25 Jun 2022 21:01:32 +0000
Message-ID: <178500.rc906723792@nixpkgs.nixlore.dev>
In-Reply-To: <178500.patch.62a4d1276921@nixpkgs.nixlore.dev>
References: <178500@nixpkgs.nixlore.dev> <178500.patch.62a4d1276921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178500#discussion_r906723792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdevelop/kdevelop.nix b/pkgs/applications/kde/kdevelop/kdevelop.nix
> @@ -1,21 +1,18 @@
> [...]
> -, libksysguard, konsole, llvmPackages, makeWrapper, kpurpose, boost
> +, libksysguard, konsole, llvmPackages_13, makeWrapper, kpurpose, boost
> +, qtwebengine, cppcheck
>  }:
>  
> +let
> +  llvmPackages = llvmPackages_13;
> +in

can we do this where the callPackage for this is? If not easily then this is also fine.
