From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopac: init at 22.0.6
Date: Mon, 06 Feb 2023 15:04:30 +0000
Message-ID: <214935.rc1097504725@nixpkgs.nixlore.dev>
In-Reply-To: <214935.patch.2051d47229cd@nixpkgs.nixlore.dev>
References: <214935@nixpkgs.nixlore.dev> <214935.patch.2051d47229cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214935#discussion_r1097504725
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9116,6 +9116,8 @@ with pkgs;
>  
>    mob = callPackage ../applications/misc/mob {};
>  
> +  mopac = callPackage ../applications/science/chemistry/mopac { };

I think there is a "chemistry" section  in the top level file.
