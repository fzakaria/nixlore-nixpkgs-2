From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclondds: init at 0.10.2
Date: Sat, 18 Feb 2023 20:57:06 +0000
Message-ID: <194930.rc1111110520@nixpkgs.nixlore.dev>
In-Reply-To: <194930.patch.6659191e4488@nixpkgs.nixlore.dev>
References: <194930@nixpkgs.nixlore.dev> <194930.patch.6659191e4488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194930#discussion_r1111110520
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3095,6 +3095,8 @@ with pkgs;
>  
>    cuelsp = callPackage ../development/tools/cuelsp {};
>  
> +  cyclondds = callPackage ../development/libraries/cyclondds { };

`s/cyclondds/cyclonedds/`
