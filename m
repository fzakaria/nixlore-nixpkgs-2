From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ronin: init at 2.0.1
Date: Thu, 06 Apr 2023 14:17:10 +0000
Message-ID: <224580.rc1159863293@nixpkgs.nixlore.dev>
In-Reply-To: <224580.patch.eeefa71db439@nixpkgs.nixlore.dev>
References: <224580@nixpkgs.nixlore.dev> <224580.patch.eeefa71db439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224580#discussion_r1159863293
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39810,4 +39810,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  ronin = callPackage ../tools/security/ronin { };

Place in alphabetical order in the approximate position.
