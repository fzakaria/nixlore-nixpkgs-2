From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zgrab2: init at 20210327-17a5257
Date: Sat, 27 Mar 2021 00:14:13 +0000
Message-ID: <117739.rc602639633@nixpkgs.nixlore.dev>
In-Reply-To: <117739.patch.4f173f616d3e@nixpkgs.nixlore.dev>
References: <117739@nixpkgs.nixlore.dev> <117739.patch.4f173f616d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117739#discussion_r602639633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26692,6 +26692,8 @@ in
>      autoconf = buildPackages.autoconf269;
>    };
>  
> +  zgrab2 = callPackage ../tools/security/zgrab2 {};

```suggestion
  zgrab2 = callPackage ../tools/security/zgrab2 { };
```
