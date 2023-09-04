From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipscan: set alias `angryipscanner` for package
Date: Mon, 04 Sep 2023 10:29:28 +0000
Message-ID: <252555.rc1314748190@nixpkgs.nixlore.dev>
In-Reply-To: <252555.rc1311709241@nixpkgs.nixlore.dev>
References: <252555@nixpkgs.nixlore.dev> <252555.rc1311709241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252555#discussion_r1314748190
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9437,6 +9437,7 @@ with pkgs;
>    ipinfo = callPackage ../tools/networking/ipinfo { };
>  
>    ipscan = callPackage ../tools/security/ipscan { };
> +  angryipscanner = ipscan;

@SuperSandro2000 Done!
