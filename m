From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaa: init at 1.1.1
Date: Sun, 27 Nov 2022 18:41:36 +0000
Message-ID: <203290.rc1032992059@nixpkgs.nixlore.dev>
In-Reply-To: <203290.patch.470353b625e2@nixpkgs.nixlore.dev>
References: <203290@nixpkgs.nixlore.dev> <203290.patch.470353b625e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203290#discussion_r1032992059
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3089,6 +3089,8 @@ with pkgs;
>  
>    bat-extras = recurseIntoAttrs (callPackages ../tools/misc/bat-extras { });
>  
> +  aaa = callPackage ../tools/misc/aaa {};

please keep this in (mostly) alphabetical order
