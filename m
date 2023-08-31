From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipscan: set alias `angryipscanner` for package
Date: Thu, 31 Aug 2023 12:55:02 +0000
Message-ID: <252555.rc1311586282@nixpkgs.nixlore.dev>
In-Reply-To: <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
References: <252555@nixpkgs.nixlore.dev> <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252555#discussion_r1311586282
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3152,6 +3152,8 @@ with pkgs;
>  
>    angle-grinder = callPackage ../tools/text/angle-grinder { };
>  
> +  angryipscanner = callPackage ../tools/security/ipscan { };

Just put `angryipscanner = ipscan;` under `ipscan = callPackage ...`.
