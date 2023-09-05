From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipscan: set alias `angryipscanner` for package
Date: Tue, 05 Sep 2023 20:47:39 +0000
Message-ID: <252555.rc1316390812@nixpkgs.nixlore.dev>
In-Reply-To: <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
References: <252555@nixpkgs.nixlore.dev> <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252555#discussion_r1316390812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9437,6 +9437,8 @@ with pkgs;
>    ipinfo = callPackage ../tools/networking/ipinfo { };
>  
>    ipscan = callPackage ../tools/security/ipscan { };
> +  # `ipscan` is commonly known under the name `angryipscanner`

```suggestion
  # ipscan is commonly known under the name angryipscanner
```
I wouldn't set those in comments
