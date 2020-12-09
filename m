From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krew: init at 0.4.0
Date: Wed, 09 Dec 2020 03:25:25 +0000
Message-ID: <104910.rc538977108@nixpkgs.nixlore.dev>
In-Reply-To: <104910.rc530597111@nixpkgs.nixlore.dev>
References: <104910@nixpkgs.nixlore.dev> <104910.rc530597111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104910#discussion_r538977108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11540,6 +11540,7 @@ in
>    kind = callPackage ../development/tools/kind {  };
>  
>    khronos-ocl-icd-loader = callPackage ../development/libraries/khronos-ocl-icd-loader {  };
> +  krew = callPackage ../development/tools/krew { };

You have a space at the end which fails the editor check.
