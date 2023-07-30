From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espup: init at 0.4.1
Date: Sun, 30 Jul 2023 20:56:18 +0000
Message-ID: <246087.rc1278617908@nixpkgs.nixlore.dev>
In-Reply-To: <246087.patch.79e370f220bf@nixpkgs.nixlore.dev>
References: <246087@nixpkgs.nixlore.dev> <246087.patch.79e370f220bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246087#discussion_r1278617908
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41544,4 +41544,5 @@ with pkgs;
>  
>    wttrbar = callPackage ../applications/misc/wttrbar { };
>  
> +  espup = callPackage ../development/tools/espup { };

This doesn't seem to be at the right place, please sort it out.
