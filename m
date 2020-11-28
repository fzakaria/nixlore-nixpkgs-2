From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tap-plugins: init at 1.0.1
Date: Sat, 28 Nov 2020 05:50:21 +0000
Message-ID: <90580.rc531910829@nixpkgs.nixlore.dev>
In-Reply-To: <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
References: <90580@nixpkgs.nixlore.dev> <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90580#discussion_r531910829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20593,6 +20593,8 @@ in
>  
>    caps = callPackage ../applications/audio/caps { };
>  
> +  tap-plugins = callPackage ../applications/audio/tap-plugins { };

Please sort this alphabetically.
