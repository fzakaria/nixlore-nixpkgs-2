From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipscan: set alias `angryipscanner` for package
Date: Thu, 31 Aug 2023 14:18:17 +0000
Message-ID: <252555.rc1311709241@nixpkgs.nixlore.dev>
In-Reply-To: <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
References: <252555@nixpkgs.nixlore.dev> <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252555#discussion_r1311709241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9437,6 +9437,7 @@ with pkgs;
>    ipinfo = callPackage ../tools/networking/ipinfo { };
>  
>    ipscan = callPackage ../tools/security/ipscan { };
> +  angryipscanner = ipscan;

I could imagine that in the future the question raises why we did this. Maybe we can add a short (~8 words) comment to clarify this?
